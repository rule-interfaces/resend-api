public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Resend.API.Webhooks.Events {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Attempts: Attempts.Interface, Sendable {
        public protocol Interface {
            func get(webhookId: String, eventId: String, _ query: Resend.API.Webhooks.Events.Attempts.Request.GetQuery) async throws(Resend.Failure) -> Resend.ListWebhookEventAttemptsResponse
        }
    }
}

extension Resend.API.Webhooks.Events.Attempts: HTTP.Interface {}

extension Resend.API.Webhooks.Events.Attempts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "webhooks"
        \.webhookId
        "events"
        \.eventId
        "attempts"
        HTTP.Query.form(Resend.API.Webhooks.Events.Attempts.Request.GetQuery.self)
    }
}

extension Resend.API.Webhooks.Events.Attempts {
    public enum Request {}
}

extension Resend.API.Webhooks.Events.Attempts.Request {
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
