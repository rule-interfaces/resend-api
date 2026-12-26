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
    public struct Topics: Topics.Interface, Sendable {
        public protocol Interface {
            func get(_ query: ResendContracts.API.Topics.Request.GetQuery) async throws(Resend.Failure) -> Resend.ListTopicsResponseSuccess
            func create(_ request: ResendContracts.API.Topics.Request.Create) async throws(Resend.Failure) -> Resend.CreateTopicResponseSuccess
            func get(id: String) async throws(Resend.Failure) -> Resend.GetTopicResponseSuccess
            func update(id: String, _ request: ResendContracts.API.Topics.Request.Update) async throws(Resend.Failure) -> Resend.UpdateTopicResponseSuccess
            func delete(id: String) async throws(Resend.Failure) -> Resend.RemoveTopicResponseSuccess
        }
    }
}

extension ResendContracts.API.Topics: HTTP.Interface {}

extension ResendContracts.API.Topics.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "topics"
        HTTP.Query.form(ResendContracts.API.Topics.Request.GetQuery.self)
    }
}

extension ResendContracts.API.Topics.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "topics"
        HTTP.Body.json(ResendContracts.API.Topics.Request.Create.self)
    }
}

extension ResendContracts.API.Topics.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "topics"
        \.id
    }
}

extension ResendContracts.API.Topics.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "topics"
        \.id
        HTTP.Body.json(ResendContracts.API.Topics.Request.Update.self)
    }
}

extension ResendContracts.API.Topics.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "topics"
        \.id
    }
}

extension ResendContracts.API.Topics {
    public enum Request {}
}

extension ResendContracts.API.Topics.Request {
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

extension ResendContracts.API.Topics.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var defaultSubscription: ResendContracts.API.Topics.Request.Create.DefaultSubscription
        public var description: String?
        public var visibility: ResendContracts.API.Topics.Request.Create.Visibility?

        public init(
            name: String,
            defaultSubscription: ResendContracts.API.Topics.Request.Create.DefaultSubscription,
            description: String? = nil,
            visibility: ResendContracts.API.Topics.Request.Create.Visibility? = nil
        ) {
            self.name = name
            self.defaultSubscription = defaultSubscription
            self.description = description
            self.visibility = visibility
        }
    }
}

extension ResendContracts.API.Topics.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var description: String?
        public var visibility: ResendContracts.API.Topics.Request.Update.Visibility?

        public init(name: String? = nil, description: String? = nil, visibility: ResendContracts.API.Topics.Request.Update.Visibility? = nil) {
            self.name = name
            self.description = description
            self.visibility = visibility
        }
    }
}

extension ResendContracts.API.Topics.Request.Create.DefaultSubscription {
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

extension ResendContracts.API.Topics.Request.Create.Visibility {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "public": .`public`
            case "private": .`private`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`public`: "public"
        case .`private`: "private"
        case .other(let value): value
        }
    }
}

extension ResendContracts.API.Topics.Request.Create {
    public enum DefaultSubscription: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case optIn
        case optOut
        case other(String)
    }
}

extension ResendContracts.API.Topics.Request.Create {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `public`
        case `private`
        case other(String)
    }
}

extension ResendContracts.API.Topics.Request.Update.Visibility {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "public": .`public`
            case "private": .`private`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`public`: "public"
        case .`private`: "private"
        case .other(let value): value
        }
    }
}

extension ResendContracts.API.Topics.Request.Update {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `public`
        case `private`
        case other(String)
    }
}
