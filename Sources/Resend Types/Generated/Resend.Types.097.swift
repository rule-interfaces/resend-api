public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationRun: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var id: String?
        public var status: Resend.AutomationRun.Status?
        public var statusReason: String?
        public var startedAt: String?
        public var completedAt: String?
        public var createdAt: String?
        public var steps: [Resend.AutomationRunStep]?

        public init(
            object: String? = nil,
            id: String? = nil,
            status: Resend.AutomationRun.Status? = nil,
            statusReason: String? = nil,
            startedAt: String? = nil,
            completedAt: String? = nil,
            createdAt: String? = nil,
            steps: [Resend.AutomationRunStep]? = nil
        ) {
            self.object = object
            self.id = id
            self.status = status
            self.statusReason = statusReason
            self.startedAt = startedAt
            self.completedAt = completedAt
            self.createdAt = createdAt
            self.steps = steps
        }
    }
}

extension Resend.AutomationRun.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "running": .running
            case "completed": .completed
            case "failed": .failed
            case "cancelled": .cancelled
            case "quota_exceeded": .quotaExceeded
            case "skipped": .skipped
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .running: "running"
        case .completed: "completed"
        case .failed: "failed"
        case .cancelled: "cancelled"
        case .quotaExceeded: "quota_exceeded"
        case .skipped: "skipped"
        case .other(let value): value
        }
    }
}

extension Resend.AutomationRun {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case running
        case completed
        case failed
        case cancelled
        case quotaExceeded
        case skipped
        case other(String)
    }
}
