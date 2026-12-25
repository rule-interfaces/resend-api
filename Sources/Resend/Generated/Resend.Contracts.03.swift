public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Resend.API.Emails.Receiving {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Attachments: Attachments.Interface, Sendable {
        public protocol Interface {
            func get(emailId: String, _ query: Resend.API.Emails.Receiving.Attachments.Request.GetEmailIdQueryQuery) async throws(Resend.Failure) -> Resend.ListAttachmentsResponse
            func get(emailId: String, attachmentId: String) async throws(Resend.Failure) -> Resend.RetrievedAttachment
        }
    }
}

extension Resend.API.Emails.Receiving.Attachments: HTTP.Interface {}

extension Resend.API.Emails.Receiving.Attachments.GetEmailIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "emails/receiving"
        \.emailId
        "attachments"
        HTTP.Query.form(Resend.API.Emails.Receiving.Attachments.Request.GetEmailIdQueryQuery.self)
    }
}

extension Resend.API.Emails.Receiving.Attachments.GetEmailIdAttachmentId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "emails/receiving"
        \.emailId
        "attachments"
        \.attachmentId
    }
}

extension Resend.API.Emails.Receiving.Attachments {
    public enum Request {}
}

extension Resend.API.Emails.Receiving.Attachments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetEmailIdQueryQuery: Hashable, Sendable, Form.Coded {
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
