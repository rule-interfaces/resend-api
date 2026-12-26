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
    public struct ApiKeys: ApiKeys.Interface, Sendable {
        public protocol Interface {
            func get(_ query: ResendContracts.API.ApiKeys.Request.GetQuery) async throws(Resend.Failure) -> Resend.ListApiKeysResponse
            func create(_ request: ResendContracts.API.ApiKeys.Request.Create) async throws(Resend.Failure) -> Resend.CreateApiKeyResponse
            func update(apiKeyId: String, _ request: ResendContracts.API.ApiKeys.Request.Update) async throws(Resend.Failure) -> Resend.UpdateApiKeyResponse
            func delete(apiKeyId: String) async throws(Resend.Failure) -> Resend.DeleteApiKeyResponse
        }
    }
}

extension ResendContracts.API.ApiKeys: HTTP.Interface {}

extension ResendContracts.API.ApiKeys.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api-keys"
        HTTP.Query.form(ResendContracts.API.ApiKeys.Request.GetQuery.self)
    }
}

extension ResendContracts.API.ApiKeys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api-keys"
        HTTP.Body.json(ResendContracts.API.ApiKeys.Request.Create.self)
    }
}

extension ResendContracts.API.ApiKeys.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api-keys"
        \.apiKeyId
        HTTP.Body.json(ResendContracts.API.ApiKeys.Request.Update.self)
    }
}

extension ResendContracts.API.ApiKeys.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api-keys"
        \.apiKeyId
    }
}

extension ResendContracts.API.ApiKeys {
    public enum Request {}
}

extension ResendContracts.API.ApiKeys.Request {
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

extension ResendContracts.API.ApiKeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var permission: ResendContracts.API.ApiKeys.Request.Create.Permission?
        public var domainId: String?

        public init(name: String, permission: ResendContracts.API.ApiKeys.Request.Create.Permission? = nil, domainId: String? = nil) {
            self.name = name
            self.permission = permission
            self.domainId = domainId
        }
    }
}

extension ResendContracts.API.ApiKeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension ResendContracts.API.ApiKeys.Request.Create.Permission {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "full_access": .fullAccess
            case "sending_access": .sendingAccess
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fullAccess: "full_access"
        case .sendingAccess: "sending_access"
        case .other(let value): value
        }
    }
}

extension ResendContracts.API.ApiKeys.Request.Create {
    public enum Permission: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fullAccess
        case sendingAccess
        case other(String)
    }
}
