public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Resend.API.Emails {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Receiving: Receiving.Interface, Sendable {
        public protocol Interface {
            var attachments: Resend.API.Emails.Receiving.Attachments { get }
            func get(_ query: Resend.API.Emails.Receiving.Request.GetQueryQuery) async throws(Resend.Failure) -> Resend.ListReceivedEmailsResponse
            func get(emailId: String, _ query: Resend.API.Emails.Receiving.Request.GetEmailIdQuery) async throws(Resend.Failure) -> Resend.GetReceivedEmailResponse
        }
    }
}

extension Resend.API.Emails.Receiving: HTTP.Interface {}

extension Resend.API.Emails.Receiving.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "emails/receiving"
        HTTP.Query.form(Resend.API.Emails.Receiving.Request.GetQueryQuery.self)
    }
}

extension Resend.API.Emails.Receiving.GetEmailId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "emails/receiving"
        \.emailId
        HTTP.Query.form(Resend.API.Emails.Receiving.Request.GetEmailIdQuery.self)
    }
}

extension Resend.API.Emails.Receiving {
    public enum Request {}
}

extension Resend.API.Emails.Receiving.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQueryQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var after: String?
        public var before: String?
        public var to: Resend.Joined<String>?
        public var startDate: String?
        public var endDate: String?

        public init(limit: Int64? = nil, after: String? = nil, before: String? = nil, to: Resend.Joined<String>? = nil, startDate: String? = nil, endDate: String? = nil) {
            self.limit = limit
            self.after = after
            self.before = before
            self.to = to
            self.startDate = startDate
            self.endDate = endDate
        }
    }
}

extension Resend.API.Emails.Receiving.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetEmailIdQuery: Hashable, Sendable, Form.Coded {
        public var htmlFormat: Resend.API.Emails.Receiving.Request.GetEmailIdQuery.HtmlFormat?

        public init(htmlFormat: Resend.API.Emails.Receiving.Request.GetEmailIdQuery.HtmlFormat? = nil) {
            self.htmlFormat = htmlFormat
        }
    }
}

extension Resend.API.Emails.Receiving.Request.GetEmailIdQuery {
    public enum HtmlFormat: String, Hashable, Sendable, Form.Coded {
        case dataUri = "data_uri"
        case cid
    }
}
