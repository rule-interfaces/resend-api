public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_9562
public import Resend_Types

extension ResendContracts.API.Emails {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Receiving: Receiving.Interface, Sendable {
        public protocol Interface {
            var attachments: ResendContracts.API.Emails.Receiving.Attachments { get }
            func get(_ query: ResendContracts.API.Emails.Receiving.Request.GetQuery) async throws(Resend.Failure) -> Resend.ListReceivedEmailsResponse
            func get(
                emailId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: ResendContracts.API.Emails.Receiving.Request.GetEmailIdQuery
            ) async throws(Resend.Failure) -> Resend.GetReceivedEmailResponse
        }
    }
}

extension ResendContracts.API.Emails.Receiving: HTTP.Interface {}

extension ResendContracts.API.Emails.Receiving.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "emails/receiving"
        HTTP.Query.form(ResendContracts.API.Emails.Receiving.Request.GetQuery.self)
    }
}

extension ResendContracts.API.Emails.Receiving.GetEmailId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "emails/receiving"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(ResendContracts.API.Emails.Receiving.Request.GetEmailIdQuery.self)
    }
}

extension ResendContracts.API.Emails.Receiving {
    public enum Request {}
}

extension ResendContracts.API.Emails.Receiving.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var after: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var before: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var to: Resend.Joined<String>?
        public var startDate: String?
        public var endDate: String?

        public init(
            limit: Int64? = nil,
            after: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            before: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            to: Resend.Joined<String>? = nil,
            startDate: String? = nil,
            endDate: String? = nil
        ) {
            self.limit = limit
            self.after = after
            self.before = before
            self.to = to
            self.startDate = startDate
            self.endDate = endDate
        }
    }
}

extension ResendContracts.API.Emails.Receiving.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetEmailIdQuery: Hashable, Sendable, Form.Coded {
        public var htmlFormat: ResendContracts.API.Emails.Receiving.Request.GetEmailIdQuery.HtmlFormat?

        public init(htmlFormat: ResendContracts.API.Emails.Receiving.Request.GetEmailIdQuery.HtmlFormat? = nil) {
            self.htmlFormat = htmlFormat
        }
    }
}

extension ResendContracts.API.Emails.Receiving.Request.GetEmailIdQuery.HtmlFormat {
    public var description: String { rawValue }
}

extension ResendContracts.API.Emails.Receiving.Request.GetEmailIdQuery {
    public enum HtmlFormat: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case dataUri = "data_uri"
        case cid
    }
}
