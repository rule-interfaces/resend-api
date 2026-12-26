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
public import Resend_Types

extension ResendContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            var send: ResendContracts.API.Events.Send { get }
            func get(_ query: ResendContracts.API.Events.Request.GetQuery) async throws(Resend.Failure) -> Resend.ListEventsResponse
            func create(_ request: ResendContracts.API.Events.Request.Create) async throws(Resend.Failure) -> Resend.CreateEventResponse
            func get(identifier: String) async throws(Resend.Failure) -> Resend.Event
            func update(identifier: String, _ request: ResendContracts.API.Events.Request.Update) async throws(Resend.Failure) -> Resend.UpdateEventResponse
            func delete(identifier: String) async throws(Resend.Failure) -> Resend.RemoveEventResponse
        }
    }
}

extension ResendContracts.API.Events: HTTP.Interface {}

extension ResendContracts.API.Events.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "events"
        HTTP.Query.form(ResendContracts.API.Events.Request.GetQuery.self)
    }
}

extension ResendContracts.API.Events.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "events"
        HTTP.Body.json(ResendContracts.API.Events.Request.Create.self)
    }
}

extension ResendContracts.API.Events.GetIdentifier: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "events"
        \.identifier
    }
}

extension ResendContracts.API.Events.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "events"
        \.identifier
        HTTP.Body.json(ResendContracts.API.Events.Request.Update.self)
    }
}

extension ResendContracts.API.Events.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "events"
        \.identifier
    }
}

extension ResendContracts.API.Events {
    public enum Request {}
}

extension ResendContracts.API.Events.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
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

extension ResendContracts.API.Events.Request {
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

extension ResendContracts.API.Events.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var schema: JSON?

        public init(schema: JSON? = nil) {
            self.schema = schema
        }
    }
}
