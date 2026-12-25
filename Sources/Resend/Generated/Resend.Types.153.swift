public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListEmailsItem: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var messageId: String?
        public var to: [String]?
        public var from: String?
        public var createdAt: String?
        public var subject: String?
        public var bcc: [String]?
        public var cc: [String]?
        public var replyTo: [String]?
        public var lastEvent: Resend.ListEmailsItem.LastEvent?
        public var scheduledAt: String?

        public init(
            id: String? = nil,
            messageId: String? = nil,
            to: [String]? = nil,
            from: String? = nil,
            createdAt: String? = nil,
            subject: String? = nil,
            bcc: [String]? = nil,
            cc: [String]? = nil,
            replyTo: [String]? = nil,
            lastEvent: Resend.ListEmailsItem.LastEvent? = nil,
            scheduledAt: String? = nil
        ) {
            self.id = id
            self.messageId = messageId
            self.to = to
            self.from = from
            self.createdAt = createdAt
            self.subject = subject
            self.bcc = bcc
            self.cc = cc
            self.replyTo = replyTo
            self.lastEvent = lastEvent
            self.scheduledAt = scheduledAt
        }
    }
}

extension Resend.ListEmailsItem {
    public enum LastEvent: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case bounced
        case canceled
        case clicked
        case complained
        case delivered
        case deliveryDelayed
        case failed
        case opened
        case queued
        case scheduled
        case sent
        case suppressed
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "bounced": .bounced
                case "canceled": .canceled
                case "clicked": .clicked
                case "complained": .complained
                case "delivered": .delivered
                case "delivery_delayed": .deliveryDelayed
                case "failed": .failed
                case "opened": .opened
                case "queued": .queued
                case "scheduled": .scheduled
                case "sent": .sent
                case "suppressed": .suppressed
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .bounced: "bounced"
            case .canceled: "canceled"
            case .clicked: "clicked"
            case .complained: "complained"
            case .delivered: "delivered"
            case .deliveryDelayed: "delivery_delayed"
            case .failed: "failed"
            case .opened: "opened"
            case .queued: "queued"
            case .scheduled: "scheduled"
            case .sent: "sent"
            case .suppressed: "suppressed"
            case .other(let value): value
            }
        }
    }
}
