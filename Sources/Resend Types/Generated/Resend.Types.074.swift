public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListWebhooksResponse: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var hasMore: Bool?
        public var data: [Resend.ListWebhooksResponse.Data]?

        public init(object: String? = nil, hasMore: Bool? = nil, data: [Resend.ListWebhooksResponse.Data]? = nil) {
            self.object = object
            self.hasMore = hasMore
            self.data = data
        }
    }
}

extension Resend.ListWebhooksResponse.Data.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension Resend.ListWebhooksResponse.Data {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}

extension Resend.ListWebhooksResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var endpoint: String?
        public var events: [String]?
        public var status: Resend.ListWebhooksResponse.Data.Status?
        public var createdAt: String?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            endpoint: String? = nil,
            events: [String]? = nil,
            status: Resend.ListWebhooksResponse.Data.Status? = nil,
            createdAt: String? = nil
        ) {
            self.id = id
            self.endpoint = endpoint
            self.events = events
            self.status = status
            self.createdAt = createdAt
        }
    }
}
