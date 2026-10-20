import Foundation

extension Goal {
    public var reminderText: String? {
        for candidate in [quote, description] {
            let trimmed = candidate?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
            if !trimmed.isEmpty { return trimmed }
        }
        return nil
    }
}
