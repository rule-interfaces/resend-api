public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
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
    public struct Contacts: Contacts.Interface, Sendable {
        public protocol Interface {
            var imports: ResendContracts.API.Contacts.Imports { get }
            var segments: ResendContracts.API.Contacts.Segments { get }
            var topics: ResendContracts.API.Contacts.Topics { get }
            func get(_ query: ResendContracts.API.Contacts.Request.GetQuery) async throws(Resend.Failure) -> Resend.ListContactsResponseSuccess
            func create(_ request: ResendContracts.API.Contacts.Request.Create) async throws(Resend.Failure) -> Resend.CreateContactResponseSuccess
            func get(id: String) async throws(Resend.Failure) -> Resend.GetContactResponseSuccess
            func update(id: String, _ request: ResendContracts.API.Contacts.Request.Update) async throws(Resend.Failure) -> Resend.UpdateContactResponseSuccess
            func delete(id: String) async throws(Resend.Failure) -> Resend.RemoveContactResponseSuccess
        }
    }
}

extension ResendContracts.API.Contacts: HTTP.Interface {}

extension ResendContracts.API.Contacts.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "contacts"
        HTTP.Query.form(ResendContracts.API.Contacts.Request.GetQuery.self)
    }
}

extension ResendContracts.API.Contacts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "contacts"
        HTTP.Body.json(ResendContracts.API.Contacts.Request.Create.self)
    }
}

extension ResendContracts.API.Contacts.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("contacts/imports")
        "contacts"
        \.id
    }
}

extension ResendContracts.API.Contacts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "contacts"
        \.id
        HTTP.Body.json(ResendContracts.API.Contacts.Request.Update.self)
    }
}

extension ResendContracts.API.Contacts.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "contacts"
        \.id
    }
}

extension ResendContracts.API.Contacts {
    public enum Request {}
}

extension ResendContracts.API.Contacts.Request {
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

extension ResendContracts.API.Contacts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var firstName: String?
        public var lastName: String?
        public var unsubscribed: Bool?
        public var properties: [String: ResendContracts.API.Contacts.Request.Create.Properties?]?
        public var segments: [ResendContracts.API.Contacts.Request.Create.Segments]?
        public var topics: [ResendContracts.API.Contacts.Request.Create.Topics]?
        public var audienceId: String?

        public init(
            email: String,
            firstName: String? = nil,
            lastName: String? = nil,
            unsubscribed: Bool? = nil,
            properties: [String: ResendContracts.API.Contacts.Request.Create.Properties?]? = nil,
            segments: [ResendContracts.API.Contacts.Request.Create.Segments]? = nil,
            topics: [ResendContracts.API.Contacts.Request.Create.Topics]? = nil,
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

extension ResendContracts.API.Contacts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var firstName: String?
        public var lastName: String?
        public var unsubscribed: Bool?
        public var properties: [String: ResendContracts.API.Contacts.Request.Update.Properties?]?

        public init(
            email: String? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            unsubscribed: Bool? = nil,
            properties: [String: ResendContracts.API.Contacts.Request.Update.Properties?]? = nil
        ) {
            self.email = email
            self.firstName = firstName
            self.lastName = lastName
            self.unsubscribed = unsubscribed
            self.properties = properties
        }
    }
}

extension ResendContracts.API.Contacts.Request.Create.Properties {
    public static var coder: Resend.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ResendContracts.API.Contacts.Request.Create.Topics.Subscription {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "opt_in": .optIn
            case "opt_out": .optOut
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .optIn: "opt_in"
        case .optOut: "opt_out"
        case .other(let value): value
        }
    }
}

extension ResendContracts.API.Contacts.Request.Create.Topics {
    public enum Subscription: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case optIn
        case optOut
        case other(String)
    }
}

extension ResendContracts.API.Contacts.Request.Create {
    public enum Properties: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension ResendContracts.API.Contacts.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Segments: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension ResendContracts.API.Contacts.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Topics: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var subscription: ResendContracts.API.Contacts.Request.Create.Topics.Subscription?

        public init(id: String? = nil, subscription: ResendContracts.API.Contacts.Request.Create.Topics.Subscription? = nil) {
            self.id = id
            self.subscription = subscription
        }
    }
}

extension ResendContracts.API.Contacts.Request.Update.Properties {
    public static var coder: Resend.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ResendContracts.API.Contacts.Request.Update {
    public enum Properties: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}
