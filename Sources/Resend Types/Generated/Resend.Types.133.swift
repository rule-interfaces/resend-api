public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetInboxThreadEmailResponseSuccess: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var direction: Resend.GetInboxThreadEmailResponseSuccess.Direction
        public var from: String
        public var to: [String]
        public var cc: [String]
        public var bcc: [String]
        public var replyTo: [String]
        public var attachments: [Resend.InboxThreadEmailAttachment]
        public var read: Bool
        public var receivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var subject: String?
        public var messageId: String?
        public var html: String?
        public var text: String?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            direction: Resend.GetInboxThreadEmailResponseSuccess.Direction,
            from: String,
            to: [String],
            cc: [String],
            bcc: [String],
            replyTo: [String],
            attachments: [Resend.InboxThreadEmailAttachment],
            read: Bool,
            receivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            subject: String? = nil,
            messageId: String? = nil,
            html: String? = nil,
            text: String? = nil
        ) {
            self.id = id
            self.direction = direction
            self.from = from
            self.to = to
            self.cc = cc
            self.bcc = bcc
            self.replyTo = replyTo
            self.attachments = attachments
            self.read = read
            self.receivedAt = receivedAt
            self.subject = subject
            self.messageId = messageId
            self.html = html
            self.text = text
        }
    }
}

extension Resend.GetInboxThreadEmailResponseSuccess.Direction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "inbound": .inbound
            case "outbound": .outbound
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inbound: "inbound"
        case .outbound: "outbound"
        case .other(let value): value
        }
    }
}

extension Resend.GetInboxThreadEmailResponseSuccess {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inbound
        case outbound
        case other(String)
    }
}
