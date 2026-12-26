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

extension ResendContracts.API.Broadcasts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ClickedLinks: ClickedLinks.Interface, Sendable {
        public protocol Interface {
            func get(id: String, _ query: ResendContracts.API.Broadcasts.ClickedLinks.Request.GetQuery) async throws(Resend.Failure) -> Resend.ListBroadcastClickedLinksResponseSuccess
        }
    }
}

extension ResendContracts.API.Broadcasts.ClickedLinks: HTTP.Interface {}

extension ResendContracts.API.Broadcasts.ClickedLinks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "broadcasts"
        \.id
        "clicked-links"
        HTTP.Query.form(ResendContracts.API.Broadcasts.ClickedLinks.Request.GetQuery.self)
    }
}

extension ResendContracts.API.Broadcasts.ClickedLinks {
    public enum Request {}
}

extension ResendContracts.API.Broadcasts.ClickedLinks.Request {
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
