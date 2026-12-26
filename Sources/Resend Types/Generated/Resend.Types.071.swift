public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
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

extension Resend.ListWebhookEventsResponse.Data.Status {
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

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .attempting: "attempting"
        case .success: "success"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Resend.ListWebhookEventsResponse.Data {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case attempting
        case success
        case failed
        case other(String)
    }
}

extension Resend.ListWebhookEventsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var status: Resend.ListWebhookEventsResponse.Data.Status?

        public init(id: String? = nil, type: String? = nil, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, status: Resend.ListWebhookEventsResponse.Data.Status? = nil) {
            self.id = id
            self.type = type
            self.createdAt = createdAt
            self.status = status
        }
    }
}
