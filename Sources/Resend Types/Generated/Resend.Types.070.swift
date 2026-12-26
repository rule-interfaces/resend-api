public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListWebhookEventAttemptsResponse: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var hasMore: Bool?
        public var data: [Resend.ListWebhookEventAttemptsResponse.Data]?

        public init(object: String? = nil, hasMore: Bool? = nil, data: [Resend.ListWebhookEventAttemptsResponse.Data]? = nil) {
            self.object = object
            self.hasMore = hasMore
            self.data = data
        }
    }
}

extension Resend.ListWebhookEventAttemptsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var httpStatusCode: Int64?
        public var response: String?
        public var sentAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(id: String? = nil, httpStatusCode: Int64? = nil, response: String? = nil, sentAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.id = id
            self.httpStatusCode = httpStatusCode
            self.response = response
            self.sentAt = sentAt
        }
    }
}
