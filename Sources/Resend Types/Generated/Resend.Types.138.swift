public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateInboxThreadResponseSuccess: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var folder: Resend.UpdateInboxThreadResponseSuccess.Folder
        public var labels: [Resend.InboxThreadLabel]
        public var read: Bool
        public var subject: String?

        public init(
            object: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            folder: Resend.UpdateInboxThreadResponseSuccess.Folder,
            labels: [Resend.InboxThreadLabel],
            read: Bool,
            subject: String? = nil
        ) {
            self.object = object
            self.id = id
            self.folder = folder
            self.labels = labels
            self.read = read
            self.subject = subject
        }
    }
}

extension Resend.UpdateInboxThreadResponseSuccess.Folder {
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

extension Resend.UpdateInboxThreadResponseSuccess {
    public enum Folder: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inbox
        case archive
        case spam
        case sent
        case trash
        case other(String)
    }
}
