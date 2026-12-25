public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Resend.API.Webhooks {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            var attempts: Resend.API.Webhooks.Events.Attempts { get }
            func get(webhookId: String, _ query: Resend.API.Webhooks.Events.Request.GetWebhookIdQueryQuery) async throws(Resend.Failure) -> Resend.ListWebhookEventsResponse
            func get(webhookId: String, eventId: String) async throws(Resend.Failure) -> Resend.GetWebhookEventResponse
            func replay(webhookId: String, eventId: String) async throws(Resend.Failure) -> Resend.ReplayWebhookEventResponse
        }
    }
}

extension Resend.API.Webhooks.Events: HTTP.Interface {}

extension Resend.API.Webhooks.Events.GetWebhookIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "webhooks"
        \.webhookId
        "events"
        HTTP.Query.form(Resend.API.Webhooks.Events.Request.GetWebhookIdQueryQuery.self)
    }
}

extension Resend.API.Webhooks.Events.GetWebhookIdEventId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "webhooks"
        \.webhookId
        "events"
        \.eventId
    }
}

extension Resend.API.Webhooks.Events.Replay: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "webhooks"
        \.webhookId
        "events"
        \.eventId
        "replay"
    }
}

extension Resend.API.Webhooks.Events {
    public enum Request {}
}

extension Resend.API.Webhooks.Events.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetWebhookIdQueryQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var after: String?

        public init(limit: Int64? = nil, after: String? = nil) {
            self.limit = limit
            self.after = after
        }
    }
}
