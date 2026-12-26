public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationStepResponse: Hashable, Sendable, JSON.Coded {
        public var key: String?
        public var type: Resend.AutomationStepResponse.TypeValue?
        public var config: JSON?

        public init(key: String? = nil, type: Resend.AutomationStepResponse.TypeValue? = nil, config: JSON? = nil) {
            self.key = key
            self.type = type
            self.config = config
        }
    }
}

extension Resend.AutomationStepResponse.TypeValue {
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

extension Resend.AutomationStepResponse {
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
