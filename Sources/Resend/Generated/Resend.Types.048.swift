public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetContactImportResponseSuccess: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var id: String?
        public var status: Resend.GetContactImportResponseSuccess.Status?
        public var createdAt: String?
        public var completedAt: String?
        public var counts: Resend.ContactImportCounts?

        public init(
            object: String? = nil,
            id: String? = nil,
            status: Resend.GetContactImportResponseSuccess.Status? = nil,
            createdAt: String? = nil,
            completedAt: String? = nil,
            counts: Resend.ContactImportCounts? = nil
        ) {
            self.object = object
            self.id = id
            self.status = status
            self.createdAt = createdAt
            self.completedAt = completedAt
            self.counts = counts
        }
    }
}

extension Resend.GetContactImportResponseSuccess {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case queued
        case inProgress
        case completed
        case failed
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "queued": .queued
                case "in_progress": .inProgress
                case "completed": .completed
                case "failed": .failed
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .queued: "queued"
            case .inProgress: "in_progress"
            case .completed: "completed"
            case .failed: "failed"
            case .other(let value): value
            }
        }
    }
}
