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

extension ResendContracts.API.Webhooks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            var attempts: ResendContracts.API.Webhooks.Events.Attempts { get }
            func get(
                webhookId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: ResendContracts.API.Webhooks.Events.Request.GetWebhookIdQuery
            ) async throws(Resend.Failure) -> Resend.ListWebhookEventsResponse
            func get(webhookId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, eventId: String) async throws(Resend.Failure) -> Resend.GetWebhookEventResponse
            func replay(webhookId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, eventId: String) async throws(Resend.Failure) -> Resend.ReplayWebhookEventResponse
        }
    }
}

extension ResendContracts.API.Webhooks.Events: HTTP.Interface {}

extension ResendContracts.API.Webhooks.Events.GetWebhookIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "webhooks"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "events"
        HTTP.Query.form(ResendContracts.API.Webhooks.Events.Request.GetWebhookIdQuery.self)
    }
}

extension ResendContracts.API.Webhooks.Events.GetWebhookIdEventId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "webhooks"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "events"
        \.eventId
    }
}

extension ResendContracts.API.Webhooks.Events.Replay: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "webhooks"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "events"
        \.eventId
        "replay"
    }
}

extension ResendContracts.API.Webhooks.Events {
    public enum Request {}
}

extension ResendContracts.API.Webhooks.Events.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetWebhookIdQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var after: String?

        public init(limit: Int64? = nil, after: String? = nil) {
            self.limit = limit
            self.after = after
        }
    }
}
