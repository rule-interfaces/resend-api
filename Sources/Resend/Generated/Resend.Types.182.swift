public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InboxDraftListItem: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: Resend.InboxDraftListItem.TypeValue
        public var cc: [String]
        public var bcc: [String]
        public var updatedAt: String
        public var attachments: [Resend.InboxDraftAttachment]
        public var to: [String]?
        public var subject: String?
        public var snippet: String?
        public var threadId: String?
        public var replyToEmailId: String?

        public init(
            id: String,
            type: Resend.InboxDraftListItem.TypeValue,
            cc: [String],
            bcc: [String],
            updatedAt: String,
            attachments: [Resend.InboxDraftAttachment],
            to: [String]? = nil,
            subject: String? = nil,
            snippet: String? = nil,
            threadId: String? = nil,
            replyToEmailId: String? = nil
        ) {
            self.id = id
            self.type = type
            self.cc = cc
            self.bcc = bcc
            self.updatedAt = updatedAt
            self.attachments = attachments
            self.to = to
            self.subject = subject
            self.snippet = snippet
            self.threadId = threadId
            self.replyToEmailId = replyToEmailId
        }
    }
}

extension Resend.InboxDraftListItem {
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
