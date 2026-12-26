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

extension ResendContracts.API.Emails.Receiving {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Attachments: Attachments.Interface, Sendable {
        public protocol Interface {
            func get(
                emailId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: ResendContracts.API.Emails.Receiving.Attachments.Request.GetEmailIdQuery
            ) async throws(Resend.Failure) -> Resend.ListAttachmentsResponse
            func get(emailId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, attachmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Resend.Failure) -> Resend.RetrievedAttachment
        }
    }
}

extension ResendContracts.API.Emails.Receiving.Attachments: HTTP.Interface {}

extension ResendContracts.API.Emails.Receiving.Attachments.GetEmailIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "emails/receiving"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "attachments"
        HTTP.Query.form(ResendContracts.API.Emails.Receiving.Attachments.Request.GetEmailIdQuery.self)
    }
}

extension ResendContracts.API.Emails.Receiving.Attachments.GetEmailIdAttachmentId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "emails/receiving"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "attachments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension ResendContracts.API.Emails.Receiving.Attachments {
    public enum Request {}
}

extension ResendContracts.API.Emails.Receiving.Attachments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetEmailIdQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var after: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var before: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(limit: Int64? = nil, after: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, before: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.limit = limit
            self.after = after
            self.before = before
        }
    }
}
