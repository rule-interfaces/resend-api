public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetWebhookResponse: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var id: String?
        public var endpoint: String?
        public var events: [String]?
        public var status: Resend.GetWebhookResponse.Status?
        public var createdAt: String?
        public var signingSecret: String?

        public init(
            object: String? = nil,
            id: String? = nil,
            endpoint: String? = nil,
            events: [String]? = nil,
            status: Resend.GetWebhookResponse.Status? = nil,
            createdAt: String? = nil,
            signingSecret: String? = nil
        ) {
            self.object = object
            self.id = id
            self.endpoint = endpoint
            self.events = events
            self.status = status
            self.createdAt = createdAt
            self.signingSecret = signingSecret
        }
    }
}

extension Resend.GetWebhookResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case enabled
        case disabled
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "enabled": .enabled
                case "disabled": .disabled
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .enabled: "enabled"
            case .disabled: "disabled"
            case .other(let value): value
            }
        }
    }
}
