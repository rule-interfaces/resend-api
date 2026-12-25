public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListWebhookEventsResponse: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var hasMore: Bool?
        public var data: [Resend.ListWebhookEventsResponse.Data]?

        public init(object: String? = nil, hasMore: Bool? = nil, data: [Resend.ListWebhookEventsResponse.Data]? = nil) {
            self.object = object
            self.hasMore = hasMore
            self.data = data
        }
    }
}

extension Resend.ListWebhookEventsResponse.Data {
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

extension Resend.ListWebhookEventsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?
        public var createdAt: String?
        public var status: Resend.ListWebhookEventsResponse.Data.Status?

        public init(id: String? = nil, type: String? = nil, createdAt: String? = nil, status: Resend.ListWebhookEventsResponse.Data.Status? = nil) {
            self.id = id
            self.type = type
            self.createdAt = createdAt
            self.status = status
        }
    }
}
