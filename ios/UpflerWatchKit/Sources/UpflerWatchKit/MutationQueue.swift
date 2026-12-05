import Foundation

public enum Mutation: Codable, Sendable, Equatable {
    case habit(templateId: UUID, value: Double, requestId: UUID, day: String? = nil)
    case task(id: UUID, completed: Bool)
    case focus(FocusSessionUpload)
    case focusHabit(templateId: UUID?)
}

extension Mutation {
    var habitId: UUID? {
        if case .habit(let id, _, _, _) = self { return id }
        return nil
    }

    var taskId: UUID? {
        if case .task(let id, _) = self { return id }
        return nil
    }
}

public actor MutationQueue {
    static let maxAttempts = 5

    private struct Entry: Codable {
        var mutation: Mutation
        var attempts: Int
    }

    private let fileURL: URL
    private let client: APIClient
    private var items: [Entry]
    private var flushing = false

    public init(fileURL: URL, client: APIClient) {
        self.fileURL = fileURL
        self.client = client
        if let data = try? Data(contentsOf: fileURL),
            let loaded = try? Coding.makeDecoder().decode([Entry].self, from: data)
        {
            items = loaded
        } else {
            items = []
        }
    }

    public var pending: [Mutation] { items.map(\.mutation) }

    public func enqueue(_ m: Mutation) {
        if case .focusHabit = m {
            items.removeAll {
                if case .focusHabit = $0.mutation { return true }
                return false
            }
        }
        items.append(Entry(mutation: m, attempts: 0))
        persist()
    }

    public func clear() {
        items = []
        try? FileManager.default.removeItem(at: fileURL)
    }

    public func flush() async {
        if flushing { return }
        flushing = true
        defer { flushing = false }
        while let first = items.first {
            do {
                try await run(first.mutation)
                removeHead(first.mutation)
            } catch let e as APIError {
                switch e {
                case .server(let code) where (400..<500).contains(code) && code != 401:
                    removeHead(first.mutation)
                case .server(let code) where code == 0 || code >= 500:
                    if recordFailure(first.mutation) { continue }
                    return
                default:
                    return
                }
            } catch {
                return
            }
        }
    }

    private func removeHead(_ m: Mutation) {
        if let i = items.firstIndex(where: { $0.mutation == m }) {
            items.remove(at: i)
            persist()
        }
    }

    private func recordFailure(_ m: Mutation) -> Bool {
        guard let i = items.firstIndex(where: { $0.mutation == m }) else { return true }
        items[i].attempts += 1
        if items[i].attempts >= Self.maxAttempts {
            items.remove(at: i)
            persist()
            return true
        }
        persist()
        return false
    }

    private func run(_ m: Mutation) async throws {
        switch m {
        case .habit(let id, let value, let requestId, let day):
            try await client.setHabit(id, value: value, requestId: requestId, day: day)
        case .task(let id, let completed):
            try await client.setTask(id, completed: completed)
        case .focus(let s):
            do {
                try await client.saveFocus(s)
            } catch APIError.server(404) where s.templateId != nil {
                try await client.saveFocus(s.detached)
            }
        case .focusHabit(let id):
            try await client.setFocusHabit(id)
        }
    }

    private func persist() {
        guard let data = try? Coding.makeEncoder().encode(items) else { return }
        try? FileManager.default.createDirectory(
            at: fileURL.deletingLastPathComponent(), withIntermediateDirectories: true)
        try? data.write(to: fileURL, options: .atomic)
    }
}
