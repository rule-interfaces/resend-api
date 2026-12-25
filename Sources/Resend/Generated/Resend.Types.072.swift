public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetWebhookEventResponse: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var id: String?
        public var type: String?
        public var createdAt: String?
        public var status: Resend.GetWebhookEventResponse.Status?
        public var nextAttemptAt: String?
        public var payload: JSON?

        public init(
            object: String? = nil,
            id: String? = nil,
            type: String? = nil,
            createdAt: String? = nil,
            status: Resend.GetWebhookEventResponse.Status? = nil,
            nextAttemptAt: String? = nil,
            payload: JSON? = nil
        ) {
            self.object = object
            self.id = id
            self.type = type
            self.createdAt = createdAt
            self.status = status
            self.nextAttemptAt = nextAttemptAt
            self.payload = payload
        }
    }
}

extension Resend.GetWebhookEventResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case pending
        case attempting
        case success
        case failed
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "pending": .pending
                case "attempting": .attempting
                case "success": .success
                case "failed": .failed
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .pending: "pending"
            case .attempting: "attempting"
            case .success: "success"
            case .failed: "failed"
            case .other(let value): value
            }
        }
    }
}
