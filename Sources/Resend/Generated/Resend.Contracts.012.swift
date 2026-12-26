public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Resend_Types

extension ResendContracts.API.Oauth {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Grants: Grants.Interface, Sendable {
        public protocol Interface {
            func get(_ query: ResendContracts.API.Oauth.Grants.Request.GetQuery) async throws(Resend.Failure) -> Resend.ListOAuthGrantsResponse
            func delete(oauthGrantId: String) async throws(Resend.Failure) -> Resend.RevokeOAuthGrantResponse
        }
    }
}

extension ResendContracts.API.Oauth.Grants: HTTP.Interface {}

extension ResendContracts.API.Oauth.Grants.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "oauth/grants"
        HTTP.Query.form(ResendContracts.API.Oauth.Grants.Request.GetQuery.self)
    }
}

extension ResendContracts.API.Oauth.Grants.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "oauth/grants"
        \.oauthGrantId
    }
}

extension ResendContracts.API.Oauth.Grants {
    public enum Request {}
}

extension ResendContracts.API.Oauth.Grants.Request {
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
