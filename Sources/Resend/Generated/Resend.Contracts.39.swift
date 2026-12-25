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
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            var send: Resend.API.Events.Send { get }
            func get(_ query: Resend.API.Events.Request.GetQueryQuery) async throws(Resend.Failure) -> Resend.ListEventsResponse
            func create(_ request: Resend.API.Events.Request.Create) async throws(Resend.Failure) -> Resend.CreateEventResponse
            func get(identifier: String) async throws(Resend.Failure) -> Resend.Event
            func update(identifier: String, _ request: Resend.API.Events.Request.Update) async throws(Resend.Failure) -> Resend.UpdateEventResponse
            func delete(identifier: String) async throws(Resend.Failure) -> Resend.RemoveEventResponse
        }
    }
}

extension Resend.API.Events: HTTP.Interface {}

extension Resend.API.Events.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "events"
        HTTP.Query.form(Resend.API.Events.Request.GetQueryQuery.self)
    }
}

extension Resend.API.Events.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "events"
        HTTP.Body.json(Resend.API.Events.Request.Create.self)
    }
}

extension Resend.API.Events.GetIdentifier: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "events"
        \.identifier
    }
}

extension Resend.API.Events.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "events"
        \.identifier
        HTTP.Body.json(Resend.API.Events.Request.Update.self)
    }
}

extension Resend.API.Events.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "events"
        \.identifier
    }
}

extension Resend.API.Events {
    public enum Request {}
}

extension Resend.API.Events.Request {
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

extension Resend.API.Events.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var schema: JSON?

        public init(name: String, schema: JSON? = nil) {
            self.name = name
            self.schema = schema
        }
    }
}

extension Resend.API.Events.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var schema: JSON?

        public init(schema: JSON? = nil) {
            self.schema = schema
        }
    }
}
