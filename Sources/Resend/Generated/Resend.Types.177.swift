public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InboxThreadSearchResult: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var to: [String]
        public var cc: [String]
        public var bcc: [String]
        public var labels: [Resend.InboxThreadLabel]
        public var emailCount: Int64
        public var hasAttachment: Bool
        public var hasDraft: Bool
        public var read: Bool
        public var receivedAt: String
        public var folder: Resend.InboxThreadSearchResult.Folder
        public var subject: String?
        public var from: String?
        public var matchedEmailId: String?

        public init(
            id: String,
            to: [String],
            cc: [String],
            bcc: [String],
            labels: [Resend.InboxThreadLabel],
            emailCount: Int64,
            hasAttachment: Bool,
            hasDraft: Bool,
            read: Bool,
            receivedAt: String,
            folder: Resend.InboxThreadSearchResult.Folder,
            subject: String? = nil,
            from: String? = nil,
            matchedEmailId: String? = nil
        ) {
            self.id = id
            self.to = to
            self.cc = cc
            self.bcc = bcc
            self.labels = labels
            self.emailCount = emailCount
            self.hasAttachment = hasAttachment
            self.hasDraft = hasDraft
            self.read = read
            self.receivedAt = receivedAt
            self.folder = folder
            self.subject = subject
            self.from = from
            self.matchedEmailId = matchedEmailId
        }
    }
}

extension Resend.InboxThreadSearchResult {
    public enum Folder: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case inbox
        case archive
        case spam
        case sent
        case trash
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "inbox": .inbox
                case "archive": .archive
                case "spam": .spam
                case "sent": .sent
                case "trash": .trash
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .inbox: "inbox"
            case .archive: "archive"
            case .spam: "spam"
            case .sent: "sent"
            case .trash: "trash"
            case .other(let value): value
            }
        }
    }
}
