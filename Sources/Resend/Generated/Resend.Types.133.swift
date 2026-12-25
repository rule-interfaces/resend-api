public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetInboxThreadEmailResponseSuccess: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var direction: Resend.GetInboxThreadEmailResponseSuccess.Direction
        public var from: String
        public var to: [String]
        public var cc: [String]
        public var bcc: [String]
        public var replyTo: [String]
        public var attachments: [Resend.InboxThreadEmailAttachment]
        public var read: Bool
        public var receivedAt: String
        public var subject: String?
        public var messageId: String?
        public var html: String?
        public var text: String?

        public init(
            id: String,
            direction: Resend.GetInboxThreadEmailResponseSuccess.Direction,
            from: String,
            to: [String],
            cc: [String],
            bcc: [String],
            replyTo: [String],
            attachments: [Resend.InboxThreadEmailAttachment],
            read: Bool,
            receivedAt: String,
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

extension Resend.GetInboxThreadEmailResponseSuccess {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case inbound
        case outbound
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "inbound": .inbound
                case "outbound": .outbound
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .inbound: "inbound"
            case .outbound: "outbound"
            case .other(let value): value
            }
        }
    }
}
