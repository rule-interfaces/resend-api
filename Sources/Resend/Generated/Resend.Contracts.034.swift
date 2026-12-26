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
    public struct ContactProperties: ContactProperties.Interface, Sendable {
        public protocol Interface {
            func get(_ query: ResendContracts.API.ContactProperties.Request.GetQuery) async throws(Resend.Failure) -> Resend.ListContactPropertiesResponseSuccess
            func create(_ request: ResendContracts.API.ContactProperties.Request.Create) async throws(Resend.Failure) -> Resend.CreateContactPropertyResponseSuccess
            func get(id: String) async throws(Resend.Failure) -> Resend.GetContactPropertyResponseSuccess
            func update(id: String, _ request: ResendContracts.API.ContactProperties.Request.Update) async throws(Resend.Failure) -> Resend.UpdateContactPropertyResponseSuccess
            func delete(id: String) async throws(Resend.Failure) -> Resend.RemoveContactPropertyResponseSuccess
        }
    }
}

extension ResendContracts.API.ContactProperties: HTTP.Interface {}

extension ResendContracts.API.ContactProperties.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "contact-properties"
        HTTP.Query.form(ResendContracts.API.ContactProperties.Request.GetQuery.self)
    }
}

extension ResendContracts.API.ContactProperties.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "contact-properties"
        HTTP.Body.json(ResendContracts.API.ContactProperties.Request.Create.self)
    }
}

extension ResendContracts.API.ContactProperties.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "contact-properties"
        \.id
    }
}

extension ResendContracts.API.ContactProperties.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "contact-properties"
        \.id
        HTTP.Body.json(ResendContracts.API.ContactProperties.Request.Update.self)
    }
}

extension ResendContracts.API.ContactProperties.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "contact-properties"
        \.id
    }
}

extension ResendContracts.API.ContactProperties {
    public enum Request {}
}

extension ResendContracts.API.ContactProperties.Request {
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

extension ResendContracts.API.ContactProperties.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var type: ResendContracts.API.ContactProperties.Request.Create.TypeValue
        public var fallbackValue: ResendContracts.API.ContactProperties.Request.Create.FallbackValue?

        public init(key: String, type: ResendContracts.API.ContactProperties.Request.Create.TypeValue, fallbackValue: ResendContracts.API.ContactProperties.Request.Create.FallbackValue? = nil) {
            self.key = key
            self.type = type
            self.fallbackValue = fallbackValue
        }
    }
}

extension ResendContracts.API.ContactProperties.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var fallbackValue: ResendContracts.API.ContactProperties.Request.Update.FallbackValue?

        public init(fallbackValue: ResendContracts.API.ContactProperties.Request.Update.FallbackValue? = nil) {
            self.fallbackValue = fallbackValue
        }
    }
}

extension ResendContracts.API.ContactProperties.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "string": .string
            case "number": .number
            case "boolean": .boolean
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .string: "string"
        case .number: "number"
        case .boolean: "boolean"
        case .other(let value): value
        }
    }
}

extension ResendContracts.API.ContactProperties.Request.Create.FallbackValue {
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

extension ResendContracts.API.ContactProperties.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case number
        case boolean
        case other(String)
    }
}

extension ResendContracts.API.ContactProperties.Request.Create {
    public enum FallbackValue: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension ResendContracts.API.ContactProperties.Request.Update.FallbackValue {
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

extension ResendContracts.API.ContactProperties.Request.Update {
    public enum FallbackValue: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}
