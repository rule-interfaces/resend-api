public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationRunStep: Hashable, Sendable, JSON.Coded {
        public var key: String?
        public var type: Resend.AutomationRunStep.TypeValue?
        public var status: String?
        public var startedAt: String?
        public var completedAt: String?
        public var output: JSON?
        public var error: JSON?
        public var createdAt: String?

        public init(
            key: String? = nil,
            type: Resend.AutomationRunStep.TypeValue? = nil,
            status: String? = nil,
            startedAt: String? = nil,
            completedAt: String? = nil,
            output: JSON? = nil,
            error: JSON? = nil,
            createdAt: String? = nil
        ) {
            self.key = key
            self.type = type
            self.status = status
            self.startedAt = startedAt
            self.completedAt = completedAt
            self.output = output
            self.error = error
            self.createdAt = createdAt
        }
    }
}

extension Resend.AutomationRunStep.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "send_email": .sendEmail
            case "delay": .delay
            case "wait_for_event": .waitForEvent
            case "condition": .condition
            case "contact_update": .contactUpdate
            case "contact_delete": .contactDelete
            case "add_to_segment": .addToSegment
            case "skip_repeats": .skipRepeats
            case "topic_update": .topicUpdate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .trigger: "trigger"
        case .sendEmail: "send_email"
        case .delay: "delay"
        case .waitForEvent: "wait_for_event"
        case .condition: "condition"
        case .contactUpdate: "contact_update"
        case .contactDelete: "contact_delete"
        case .addToSegment: "add_to_segment"
        case .skipRepeats: "skip_repeats"
        case .topicUpdate: "topic_update"
        case .other(let value): value
        }
    }
}

extension Resend.AutomationRunStep {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case sendEmail
        case delay
        case waitForEvent
        case condition
        case contactUpdate
        case contactDelete
        case addToSegment
        case skipRepeats
        case topicUpdate
        case other(String)
    }
}
