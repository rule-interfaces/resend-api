public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_9562
public import Resend_Types

extension ResendContracts.API.Webhooks.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Attempts: Attempts.Interface, Sendable {
        public protocol Interface {
            func get(
                webhookId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                eventId: String,
                _ query: ResendContracts.API.Webhooks.Events.Attempts.Request.GetQuery
            ) async throws(Resend.Failure) -> Resend.ListWebhookEventAttemptsResponse
        }
    }
}

extension ResendContracts.API.Webhooks.Events.Attempts: HTTP.Interface {}

extension ResendContracts.API.Webhooks.Events.Attempts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "webhooks"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "events"
        \.eventId
        "attempts"
        HTTP.Query.form(ResendContracts.API.Webhooks.Events.Attempts.Request.GetQuery.self)
    }
}

extension ResendContracts.API.Webhooks.Events.Attempts {
    public enum Request {}
}

extension ResendContracts.API.Webhooks.Events.Attempts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var after: String?

        public init(limit: Int64? = nil, after: String? = nil) {
            self.limit = limit
            self.after = after
        }
    }
}
