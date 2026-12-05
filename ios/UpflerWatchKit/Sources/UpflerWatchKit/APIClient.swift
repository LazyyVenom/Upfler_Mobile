import Foundation

public enum APIError: Error, Equatable {
    case signedOut
    case offline
    case maybeApplied
    case server(Int)
}

public actor APIClient {
    private let session: SessionStore
    private let urlSession: URLSession
    private let decoder = Coding.makeDecoder()
    private let encoder = Coding.makeEncoder()
    private var refreshTask: Task<Void, Error>?

    public init(session: SessionStore, urlSession: URLSession = .shared) {
        self.session = session
        self.urlSession = urlSession
    }

    private struct Page<T: Decodable & Sendable>: Decodable, Sendable { let items: [T] }

    private struct HabitLogBody: Encodable {
        let templateId: UUID
        let value: Double
        let mode = "SET"
        let clientRequestId: UUID
        let date: String
    }

    private struct NewTaskBody: Encodable {
        let title: String
        let endTime: Date
    }

    private struct TaskPatchBody: Encodable { let completed: Bool }

    private struct RefreshBody: Encodable { let refreshToken: String }

    private struct Tokens: Decodable {
        let accessToken: String
        let refreshToken: String
    }

    public func habits() async throws -> [Habit] {
        try decode([Habit].self, from: try await send("GET", "/habits/me"))
    }

    public func setHabit(
        _ templateId: UUID, value: Double, requestId: UUID, day: String? = nil
    ) async throws {
        let body = HabitLogBody(
            templateId: templateId, value: value, clientRequestId: requestId,
            date: day ?? Self.dayString(Date()))
        _ = try await send("POST", "/habits/logs", body: try encoder.encode(body))
    }

    public func openTasks() async throws -> [TaskItem] {
        let data = try await send("GET", "/tasks/me?uncompleted_only=true")
        return try decode(Page<TaskItem>.self, from: data).items
    }

    public func addTask(title: String, endTime: Date) async throws -> TaskItem {
        let body = NewTaskBody(title: title, endTime: endTime)
        let data = try await send("POST", "/tasks", body: try encoder.encode(body))
        return try decode(TaskItem.self, from: data)
    }

    public func setTask(_ id: UUID, completed: Bool) async throws {
        let body = try encoder.encode(TaskPatchBody(completed: completed))
        _ = try await send("PATCH", "/tasks/\(id.uuidString.lowercased())", body: body)
    }

    private struct PetsPage: Decodable, Sendable { let pets: [PetSummary] }

    public func primaryPet() async throws -> PetSummary? {
        PetSummary.primary(in: try decode(PetsPage.self, from: try await send("GET", "/pets/me")).pets)
    }

    public func focusSettings() async throws -> FocusSettings {
        try decode(FocusSettings.self, from: try await send("GET", "/focus/settings"))
    }

    public func saveFocus(_ s: FocusSessionUpload) async throws {
        _ = try await send("POST", "/focus/sessions", body: try encoder.encode(s))
    }

    private struct FocusSettingsBody: Codable {
        var focusMinutes: Int
        var shortBreakMinutes: Int
        var longBreakMinutes: Int
        var longBreakInterval: Int
        var autoLog: Bool
        var defaultTemplateId: UUID?
    }

    public func setFocusHabit(_ templateId: UUID?) async throws {
        var body = try decode(
            FocusSettingsBody.self, from: try await send("GET", "/focus/settings"))
        body.defaultTemplateId = templateId
        do {
            _ = try await send("PUT", "/focus/settings", body: try encoder.encode(body))
        } catch APIError.server(404) where templateId != nil {
            body.defaultTemplateId = nil
            _ = try await send("PUT", "/focus/settings", body: try encoder.encode(body))
        }
    }

    public static func dayString(_ day: Date) -> String {
        let c = Calendar.current.dateComponents([.year, .month, .day], from: day)
        return String(format: "%04d-%02d-%02d", c.year ?? 1970, c.month ?? 1, c.day ?? 1)
    }

    private func decode<T: Decodable>(_ type: T.Type, from data: Data) throws -> T {
        do {
            return try decoder.decode(type, from: data)
        } catch {
            throw APIError.maybeApplied
        }
    }

    private func send(_ method: String, _ path: String, body: Data? = nil) async throws -> Data {
        guard let creds = session.credentials else { throw APIError.signedOut }
        let (data, status) = try await perform(method, path, body, creds.baseURL, creds.access)
        if status != 401 { return try check(data, status) }

        try await refreshTokens(staleAccess: creds.access)
        guard let fresh = session.credentials else { throw APIError.signedOut }
        let (data2, status2) = try await perform(method, path, body, fresh.baseURL, fresh.access)
        return try check(data2, status2)
    }

    private func check(_ data: Data, _ status: Int) throws -> Data {
        guard (200..<300).contains(status) else { throw APIError.server(status) }
        return data
    }

    private func refreshTokens(staleAccess: String) async throws {
        guard let creds = session.credentials else { throw APIError.signedOut }
        if creds.access != staleAccess { return }
        if let running = refreshTask {
            try await running.value
            return
        }
        let task = Task { try await self.performRefresh(creds) }
        refreshTask = task
        defer { refreshTask = nil }
        try await task.value
    }

    private func performRefresh(_ creds: Credentials) async throws {
        let body = try encoder.encode(RefreshBody(refreshToken: creds.refresh))
        let (data, status) = try await perform(
            "POST", "/auth/refresh-token", body, creds.baseURL, nil)
        if status == 401 {
            if session.signOut(ifRefreshToken: creds.refresh) { throw APIError.signedOut }
            return
        }
        guard (200..<300).contains(status) else { throw APIError.server(status) }
        guard let tokens = try? decoder.decode(Tokens.self, from: data) else {
            throw APIError.maybeApplied
        }
        _ = session.replaceTokens(
            ifRefreshToken: creds.refresh, access: tokens.accessToken,
            refresh: tokens.refreshToken)
    }

    private func perform(
        _ method: String, _ path: String, _ body: Data?, _ base: URL, _ token: String?
    ) async throws -> (Data, Int) {
        let root = base.absoluteString.hasSuffix("/")
            ? String(base.absoluteString.dropLast()) : base.absoluteString
        guard let url = URL(string: root + path) else { throw APIError.server(0) }
        var req = URLRequest(url: url)
        req.httpMethod = method
        req.setValue("application/json", forHTTPHeaderField: "Accept")
        if let token { req.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization") }
        if let body {
            req.httpBody = body
            req.setValue("application/json", forHTTPHeaderField: "Content-Type")
        }
        do {
            let (data, response) = try await urlSession.data(for: req)
            return (data, (response as? HTTPURLResponse)?.statusCode ?? 0)
        } catch let e as URLError {
            if e.code == .cancelled { throw CancellationError() }
            throw Self.map(e)
        } catch is CancellationError {
            throw CancellationError()
        } catch {
            throw APIError.maybeApplied
        }
    }

    static func map(_ e: URLError) -> APIError {
        switch e.code {
        case .notConnectedToInternet, .networkConnectionLost, .cannotConnectToHost,
            .cannotFindHost, .dataNotAllowed:
            return .offline
        default:
            return .maybeApplied
        }
    }
}
