public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetInboxDraftResponseSuccess: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var id: String
        public var type: Resend.GetInboxDraftResponseSuccess.TypeValue
        public var cc: [String]
        public var bcc: [String]
        public var createdAt: String
        public var updatedAt: String
        public var attachments: [Resend.InboxDraftAttachment]
        public var to: [String]?
        public var subject: String?
        public var html: String?
        public var text: String?
        public var threadId: String?
        public var replyToEmailId: String?
        public var emailId: String?

        public init(
            object: String,
            id: String,
            type: Resend.GetInboxDraftResponseSuccess.TypeValue,
            cc: [String],
            bcc: [String],
            createdAt: String,
            updatedAt: String,
            attachments: [Resend.InboxDraftAttachment],
            to: [String]? = nil,
            subject: String? = nil,
            html: String? = nil,
            text: String? = nil,
            threadId: String? = nil,
            replyToEmailId: String? = nil,
            emailId: String? = nil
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

extension Resend.GetInboxDraftResponseSuccess {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case standalone
        case reply
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "standalone": .standalone
                case "reply": .reply
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .standalone: "standalone"
            case .reply: "reply"
            case .other(let value): value
            }
        }
    }
}
