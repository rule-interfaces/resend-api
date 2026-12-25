public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Resend.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Webhooks: Webhooks.Interface, Sendable {
        public protocol Interface {
            var signingSecret: Resend.API.Webhooks.SigningSecret { get }
            var events: Resend.API.Webhooks.Events { get }
            func get(_ query: Resend.API.Webhooks.Request.GetQueryQuery) async throws(Resend.Failure) -> Resend.ListWebhooksResponse
            func create(_ request: Resend.API.Webhooks.Request.Create) async throws(Resend.Failure) -> Resend.CreateWebhookResponse
            func get(webhookId: String) async throws(Resend.Failure) -> Resend.GetWebhookResponse
            func update(webhookId: String, _ request: Resend.API.Webhooks.Request.Update) async throws(Resend.Failure) -> Resend.UpdateWebhookResponse
            func delete(webhookId: String) async throws(Resend.Failure) -> Resend.DeleteWebhookResponse
        }
    }
}

extension Resend.API.Webhooks: HTTP.Interface {}

extension Resend.API.Webhooks.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "webhooks"
        HTTP.Query.form(Resend.API.Webhooks.Request.GetQueryQuery.self)
    }
}

extension Resend.API.Webhooks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "webhooks"
        HTTP.Body.json(Resend.API.Webhooks.Request.Create.self)
    }
}

extension Resend.API.Webhooks.GetWebhookId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "webhooks"
        \.webhookId
    }
}

extension Resend.API.Webhooks.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "webhooks"
        \.webhookId
        HTTP.Body.json(Resend.API.Webhooks.Request.Update.self)
    }
}

extension Resend.API.Webhooks.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "webhooks"
        \.webhookId
    }
}

extension Resend.API.Webhooks {
    public enum Request {}
}

extension Resend.API.Webhooks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQueryQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var after: String?
        public var before: String?

        public init(limit: Int64? = nil, after: String? = nil, before: String? = nil) {
            self.limit = limit
            self.after = after
            self.before = before
        }
    }
}

extension Resend.API.Webhooks.Request {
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

extension Resend.API.Webhooks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var endpoint: String?
        public var events: [String]?
        public var status: Resend.API.Webhooks.Request.Update.Status?

        public init(endpoint: String? = nil, events: [String]? = nil, status: Resend.API.Webhooks.Request.Update.Status? = nil) {
            self.endpoint = endpoint
            self.events = events
            self.status = status
        }
    }
}

extension Resend.API.Webhooks.Request.Update {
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
