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
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Resend_Types

extension ResendContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Webhooks: Webhooks.Interface, Sendable {
        public protocol Interface {
            var signingSecret: ResendContracts.API.Webhooks.SigningSecret { get }
            var events: ResendContracts.API.Webhooks.Events { get }
            func get(_ query: ResendContracts.API.Webhooks.Request.GetQuery) async throws(Resend.Failure) -> Resend.ListWebhooksResponse
            func create(_ request: ResendContracts.API.Webhooks.Request.Create) async throws(Resend.Failure) -> Resend.CreateWebhookResponse
            func get(webhookId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Resend.Failure) -> Resend.GetWebhookResponse
            func update(webhookId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: ResendContracts.API.Webhooks.Request.Update) async throws(Resend.Failure) -> Resend.UpdateWebhookResponse
            func delete(webhookId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Resend.Failure) -> Resend.DeleteWebhookResponse
        }
    }
}

extension ResendContracts.API.Webhooks: HTTP.Interface {}

extension ResendContracts.API.Webhooks.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "webhooks"
        HTTP.Query.form(ResendContracts.API.Webhooks.Request.GetQuery.self)
    }
}

extension ResendContracts.API.Webhooks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "webhooks"
        HTTP.Body.json(ResendContracts.API.Webhooks.Request.Create.self)
    }
}

extension ResendContracts.API.Webhooks.GetWebhookId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "webhooks"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension ResendContracts.API.Webhooks.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "webhooks"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(ResendContracts.API.Webhooks.Request.Update.self)
    }
}

extension ResendContracts.API.Webhooks.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "webhooks"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension ResendContracts.API.Webhooks {
    public enum Request {}
}

extension ResendContracts.API.Webhooks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var after: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var before: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(limit: Int64? = nil, after: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, before: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.limit = limit
            self.after = after
            self.before = before
        }
    }
}

extension ResendContracts.API.Webhooks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var endpoint: String
        public var events: [String]

        public init(endpoint: String, events: [String]) {
            self.endpoint = endpoint
            self.events = events
        }
    }
}

extension ResendContracts.API.Webhooks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var endpoint: String?
        public var events: [String]?
        public var status: ResendContracts.API.Webhooks.Request.Update.Status?

        public init(endpoint: String? = nil, events: [String]? = nil, status: ResendContracts.API.Webhooks.Request.Update.Status? = nil) {
            self.endpoint = endpoint
            self.events = events
            self.status = status
        }
    }
}

extension ResendContracts.API.Webhooks.Request.Update.Status {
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

extension ResendContracts.API.Webhooks.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}
