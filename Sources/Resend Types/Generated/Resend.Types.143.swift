public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetInboxDraftResponseSuccess: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var type: Resend.GetInboxDraftResponseSuccess.TypeValue
        public var cc: [String]
        public var bcc: [String]
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var attachments: [Resend.InboxDraftAttachment]
        public var to: [String]?
        public var subject: String?
        public var html: String?
        public var text: String?
        public var threadId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var replyToEmailId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var emailId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            object: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            type: Resend.GetInboxDraftResponseSuccess.TypeValue,
            cc: [String],
            bcc: [String],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            attachments: [Resend.InboxDraftAttachment],
            to: [String]? = nil,
            subject: String? = nil,
            html: String? = nil,
            text: String? = nil,
            threadId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            replyToEmailId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            emailId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.object = object
            self.id = id
            self.type = type
            self.cc = cc
            self.bcc = bcc
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.attachments = attachments
            self.to = to
            self.subject = subject
            self.html = html
            self.text = text
            self.threadId = threadId
            self.replyToEmailId = replyToEmailId
            self.emailId = emailId
        }
    }
}

extension Resend.GetInboxDraftResponseSuccess.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "standalone": .standalone
            case "reply": .reply
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standalone: "standalone"
        case .reply: "reply"
        case .other(let value): value
        }
    }
}

extension Resend.GetInboxDraftResponseSuccess {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standalone
        case reply
        case other(String)
    }
}
