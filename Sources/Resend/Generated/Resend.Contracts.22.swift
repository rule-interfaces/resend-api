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
    public struct Contacts: Contacts.Interface, Sendable {
        public protocol Interface {
            var imports: Resend.API.Contacts.Imports { get }
            var segments: Resend.API.Contacts.Segments { get }
            var topics: Resend.API.Contacts.Topics { get }
            func get(_ query: Resend.API.Contacts.Request.GetQueryQuery) async throws(Resend.Failure) -> Resend.ListContactsResponseSuccess
            func create(_ request: Resend.API.Contacts.Request.Create) async throws(Resend.Failure) -> Resend.CreateContactResponseSuccess
            func get(id: String) async throws(Resend.Failure) -> Resend.GetContactResponseSuccess
            func update(id: String, _ request: Resend.API.Contacts.Request.Update) async throws(Resend.Failure) -> Resend.UpdateContactResponseSuccess
            func delete(id: String) async throws(Resend.Failure) -> Resend.RemoveContactResponseSuccess
        }
    }
}

extension Resend.API.Contacts: HTTP.Interface {}

extension Resend.API.Contacts.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "contacts"
        HTTP.Query.form(Resend.API.Contacts.Request.GetQueryQuery.self)
    }
}

extension Resend.API.Contacts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "contacts"
        HTTP.Body.json(Resend.API.Contacts.Request.Create.self)
    }
}

extension Resend.API.Contacts.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "contacts"
        \.id
    }
}

extension Resend.API.Contacts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "contacts"
        \.id
        HTTP.Body.json(Resend.API.Contacts.Request.Update.self)
    }
}

extension Resend.API.Contacts.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "contacts"
        \.id
    }
}

extension Resend.API.Contacts {
    public enum Request {}
}

extension Resend.API.Contacts.Request {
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

extension Resend.API.Contacts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var firstName: String?
        public var lastName: String?
        public var unsubscribed: Bool?
        public var properties: [String: String]?
        public var segments: [Resend.API.Contacts.Request.Create.Segments]?
        public var topics: [Resend.API.Contacts.Request.Create.Topics]?
        public var audienceId: String?

        public init(
            email: String,
            firstName: String? = nil,
            lastName: String? = nil,
            unsubscribed: Bool? = nil,
            properties: [String: String]? = nil,
            segments: [Resend.API.Contacts.Request.Create.Segments]? = nil,
            topics: [Resend.API.Contacts.Request.Create.Topics]? = nil,
            audienceId: String? = nil
        ) {
            self.email = email
            self.firstName = firstName
            self.lastName = lastName
            self.unsubscribed = unsubscribed
            self.properties = properties
            self.segments = segments
            self.topics = topics
            self.audienceId = audienceId
        }
    }
}

extension Resend.API.Contacts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var firstName: String?
        public var lastName: String?
        public var unsubscribed: Bool?
        public var properties: [String: String]?

        public init(email: String? = nil, firstName: String? = nil, lastName: String? = nil, unsubscribed: Bool? = nil, properties: [String: String]? = nil) {
            self.email = email
            self.firstName = firstName
            self.lastName = lastName
            self.unsubscribed = unsubscribed
            self.properties = properties
        }
    }
}

extension Resend.API.Contacts.Request.Create.Topics {
    public enum Subscription: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case optIn
        case optOut
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "opt_in": .optIn
                case "opt_out": .optOut
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .optIn: "opt_in"
            case .optOut: "opt_out"
            case .other(let value): value
            }
        }
    }
}

extension Resend.API.Contacts.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Segments: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension Resend.API.Contacts.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Topics: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var subscription: Resend.API.Contacts.Request.Create.Topics.Subscription?

        public init(id: String? = nil, subscription: Resend.API.Contacts.Request.Create.Topics.Subscription? = nil) {
            self.id = id
            self.subscription = subscription
        }
    }
}
