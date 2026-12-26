public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetWebhookEventResponse: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var id: String?
        public var type: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var status: Resend.GetWebhookEventResponse.Status?
        public var nextAttemptAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var payload: JSON?

        public init(
            object: String? = nil,
            id: String? = nil,
            type: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            status: Resend.GetWebhookEventResponse.Status? = nil,
            nextAttemptAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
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

extension Resend.GetWebhookEventResponse.Status {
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

extension Resend.GetWebhookEventResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case attempting
        case success
        case failed
        case other(String)
    }
}
