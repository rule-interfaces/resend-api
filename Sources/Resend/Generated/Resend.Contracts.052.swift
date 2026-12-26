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
    public struct Inboxes: Inboxes.Interface, Sendable {
        public protocol Interface {
            var agent: ResendContracts.API.Inboxes.Agent { get }
            var labels: ResendContracts.API.Inboxes.Labels { get }
            var threads: ResendContracts.API.Inboxes.Threads { get }
            var drafts: ResendContracts.API.Inboxes.Drafts { get }
            func get(_ query: ResendContracts.API.Inboxes.Request.GetQuery) async throws(Resend.Failure) -> Resend.ListInboxesResponseSuccess
            func create(_ request: ResendContracts.API.Inboxes.Request.Create) async throws(Resend.Failure) -> Resend.CreateInboxResponseSuccess
            func get(inboxId: String) async throws(Resend.Failure) -> Resend.GetInboxResponseSuccess
            func update(inboxId: String, _ request: ResendContracts.API.Inboxes.Request.Update) async throws(Resend.Failure) -> Resend.UpdateInboxResponseSuccess
            func delete(inboxId: String) async throws(Resend.Failure) -> Resend.RemoveInboxResponseSuccess
        }
    }
}

extension ResendContracts.API.Inboxes: HTTP.Interface {}

extension ResendContracts.API.Inboxes.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "inboxes"
        HTTP.Query.form(ResendContracts.API.Inboxes.Request.GetQuery.self)
    }
}

extension ResendContracts.API.Inboxes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "inboxes"
        HTTP.Body.json(ResendContracts.API.Inboxes.Request.Create.self)
    }
}

extension ResendContracts.API.Inboxes.GetInboxId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "inboxes"
        \.inboxId
    }
}

extension ResendContracts.API.Inboxes.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "inboxes"
        \.inboxId
        HTTP.Body.json(ResendContracts.API.Inboxes.Request.Update.self)
    }
}

extension ResendContracts.API.Inboxes.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "inboxes"
        \.inboxId
    }
}

extension ResendContracts.API.Inboxes {
    public enum Request {}
}

extension ResendContracts.API.Inboxes.Request {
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

extension ResendContracts.API.Inboxes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var emailAddress: String
        public var name: String?
        public var fromName: String?
        public var forwarding: Bool?

        public init(emailAddress: String, name: String? = nil, fromName: String? = nil, forwarding: Bool? = nil) {
            self.emailAddress = emailAddress
            self.name = name
            self.fromName = fromName
            self.forwarding = forwarding
        }
    }
}

extension ResendContracts.API.Inboxes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var fromName: String?

        public init(name: String? = nil, fromName: String? = nil) {
            self.name = name
            self.fromName = fromName
        }
    }
}
