public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InboxThread: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var to: [String]
        public var cc: [String]
        public var bcc: [String]
        public var labels: [Resend.InboxThreadLabel]
        public var emailCount: Int64
        public var hasAttachment: Bool
        public var hasDraft: Bool
        public var read: Bool
        public var receivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var folder: Resend.InboxThread.Folder
        public var subject: String?
        public var from: String?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            to: [String],
            cc: [String],
            bcc: [String],
            labels: [Resend.InboxThreadLabel],
            emailCount: Int64,
            hasAttachment: Bool,
            hasDraft: Bool,
            read: Bool,
            receivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            folder: Resend.InboxThread.Folder,
            subject: String? = nil,
            from: String? = nil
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
        }
    }
}

extension Resend.InboxThread.Folder {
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

    public var rawValue: String { description }

    public var description: String {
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

extension Resend.InboxThread {
    public enum Folder: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inbox
        case archive
        case spam
        case sent
        case trash
        case other(String)
    }
}
