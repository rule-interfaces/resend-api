public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationGenericStep: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var type: Resend.AutomationGenericStep.TypeValue
        public var config: JSON

        public init(key: String, type: Resend.AutomationGenericStep.TypeValue, config: JSON) {
            self.key = key
            self.type = type
            self.config = config
        }
    }
}

extension Resend.AutomationGenericStep.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "delay": .delay
            case "wait_for_event": .waitForEvent
            case "condition": .condition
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
        case .delay: "delay"
        case .waitForEvent: "wait_for_event"
        case .condition: "condition"
        case .contactDelete: "contact_delete"
        case .addToSegment: "add_to_segment"
        case .skipRepeats: "skip_repeats"
        case .topicUpdate: "topic_update"
        case .other(let value): value
        }
    }
}

extension Resend.AutomationGenericStep {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case delay
        case waitForEvent
        case condition
        case contactDelete
        case addToSegment
        case skipRepeats
        case topicUpdate
        case other(String)
    }
}
