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

extension ResendContracts.API.Contacts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Topics: Topics.Interface, Sendable {
        public protocol Interface {
            func get(contactId: String, _ query: ResendContracts.API.Contacts.Topics.Request.GetQuery) async throws(Resend.Failure) -> Resend.GetContactTopicsResponseSuccess
            func update(contactId: String, _ request: [ResendContracts.API.Contacts.Topics.Request.UpdateBody]) async throws(Resend.Failure) -> Resend.UpdateContactTopicsResponseSuccess
        }
    }
}

extension ResendContracts.API.Contacts.Topics: HTTP.Interface {}

extension ResendContracts.API.Contacts.Topics.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("contacts/imports/{}")
        "contacts"
        \.contactId
        "topics"
        HTTP.Query.form(ResendContracts.API.Contacts.Topics.Request.GetQuery.self)
    }
}

extension ResendContracts.API.Contacts.Topics.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "contacts"
        \.contactId
        "topics"
        HTTP.Body.json([ResendContracts.API.Contacts.Topics.Request.UpdateBody].self)
    }
}

extension ResendContracts.API.Contacts.Topics {
    public enum Request {}
}

extension ResendContracts.API.Contacts.Topics.Request {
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

extension ResendContracts.API.Contacts.Topics.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateBody: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var subscription: ResendContracts.API.Contacts.Topics.Request.UpdateBody.Subscription

        public init(id: String, subscription: ResendContracts.API.Contacts.Topics.Request.UpdateBody.Subscription) {
            self.id = id
            self.subscription = subscription
        }
    }
}

extension ResendContracts.API.Contacts.Topics.Request.UpdateBody.Subscription {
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

extension ResendContracts.API.Contacts.Topics.Request.UpdateBody {
    public enum Subscription: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case optIn
        case optOut
        case other(String)
    }
}
