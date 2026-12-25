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
    public struct Suppressions: Suppressions.Interface, Sendable {
        public protocol Interface {
            var batch: Resend.API.Suppressions.Batch { get }
            func get(_ query: Resend.API.Suppressions.Request.GetQueryQuery) async throws(Resend.Failure) -> Resend.ListSuppressionsResponseSuccess
            func create(_ request: Resend.API.Suppressions.Request.Create) async throws(Resend.Failure) -> Resend.CreateSuppressionResponseSuccess
            func get(suppression: String) async throws(Resend.Failure) -> Resend.GetSuppressionResponseSuccess
            func delete(suppression: String) async throws(Resend.Failure) -> Resend.RemoveSuppressionResponseSuccess
        }
    }
}

extension Resend.API.Suppressions: HTTP.Interface {}

extension Resend.API.Suppressions.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "suppressions"
        HTTP.Query.form(Resend.API.Suppressions.Request.GetQueryQuery.self)
    }
}

extension Resend.API.Suppressions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "suppressions"
        HTTP.Body.json(Resend.API.Suppressions.Request.Create.self)
    }
}

extension Resend.API.Suppressions.GetSuppression: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "suppressions"
        \.suppression
    }
}

extension Resend.API.Suppressions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "suppressions"
        \.suppression
    }
}

extension Resend.API.Suppressions {
    public enum Request {}
}

extension Resend.API.Suppressions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQueryQuery: Hashable, Sendable, Form.Coded {
        public var origin: Resend.API.Suppressions.Request.GetQueryQuery.Origin?
        public var limit: Int64?
        public var after: String?
        public var before: String?

        public init(origin: Resend.API.Suppressions.Request.GetQueryQuery.Origin? = nil, limit: Int64? = nil, after: String? = nil, before: String? = nil) {
            self.origin = origin
            self.limit = limit
            self.after = after
            self.before = before
        }
    }
}

extension Resend.API.Suppressions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var email: String

        public init(email: String) {
            self.email = email
        }
    }
}

extension Resend.API.Suppressions.Request.GetQueryQuery {
    public enum Origin: String, Hashable, Sendable, Form.Coded {
        case bounce
        case complaint
        case manual
    }
}
