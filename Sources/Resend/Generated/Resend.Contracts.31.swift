public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Resend.API.Segments {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Contacts: Contacts.Interface, Sendable {
        public protocol Interface {
            func get(id: String, _ query: Resend.API.Segments.Contacts.Request.GetQuery) async throws(Resend.Failure) -> Resend.ListContactsResponseSuccess
        }
    }
}

extension Resend.API.Segments.Contacts: HTTP.Interface {}

extension Resend.API.Segments.Contacts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "segments"
        \.id
        "contacts"
        HTTP.Query.form(Resend.API.Segments.Contacts.Request.GetQuery.self)
    }
}

extension Resend.API.Segments.Contacts {
    public enum Request {}
}

extension Resend.API.Segments.Contacts.Request {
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
