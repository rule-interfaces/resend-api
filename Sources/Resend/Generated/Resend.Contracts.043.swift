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
    public struct Suppressions: Suppressions.Interface, Sendable {
        public protocol Interface {
            var batch: ResendContracts.API.Suppressions.Batch { get }
            func get(_ query: ResendContracts.API.Suppressions.Request.GetQuery) async throws(Resend.Failure) -> Resend.ListSuppressionsResponseSuccess
            func create(_ request: ResendContracts.API.Suppressions.Request.Create) async throws(Resend.Failure) -> Resend.CreateSuppressionResponseSuccess
            func get(suppression: String) async throws(Resend.Failure) -> Resend.GetSuppressionResponseSuccess
            func delete(suppression: String) async throws(Resend.Failure) -> Resend.RemoveSuppressionResponseSuccess
        }
    }
}

extension ResendContracts.API.Suppressions: HTTP.Interface {}

extension ResendContracts.API.Suppressions.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "suppressions"
        HTTP.Query.form(ResendContracts.API.Suppressions.Request.GetQuery.self)
    }
}

extension ResendContracts.API.Suppressions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "suppressions"
        HTTP.Body.json(ResendContracts.API.Suppressions.Request.Create.self)
    }
}

extension ResendContracts.API.Suppressions.GetSuppression: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "suppressions"
        \.suppression
    }
}

extension ResendContracts.API.Suppressions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "suppressions"
        \.suppression
    }
}

extension ResendContracts.API.Suppressions {
    public enum Request {}
}

extension ResendContracts.API.Suppressions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var origin: ResendContracts.API.Suppressions.Request.GetQuery.Origin?
        public var limit: Int64?
        public var after: String?
        public var before: String?

        public init(origin: ResendContracts.API.Suppressions.Request.GetQuery.Origin? = nil, limit: Int64? = nil, after: String? = nil, before: String? = nil) {
            self.origin = origin
            self.limit = limit
            self.after = after
            self.before = before
        }
    }
}

extension ResendContracts.API.Suppressions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var email: String

        public init(email: String) {
            self.email = email
        }
    }
}

extension ResendContracts.API.Suppressions.Request.GetQuery.Origin {
    public var description: String { rawValue }
}

extension ResendContracts.API.Suppressions.Request.GetQuery {
    public enum Origin: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case bounce
        case complaint
        case manual
    }
}
