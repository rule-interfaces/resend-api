public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationConnection: Hashable, Sendable, JSON.Coded {
        public var from: String
        public var to: String
        public var type: Resend.AutomationConnection.TypeValue?

        public init(from: String, to: String, type: Resend.AutomationConnection.TypeValue? = nil) {
            self.from = from
            self.to = to
            self.type = type
        }
    }
}

extension Resend.AutomationConnection.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "default": .`default`
            case "condition_met": .conditionMet
            case "condition_not_met": .conditionNotMet
            case "timeout": .timeout
            case "event_received": .eventReceived
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "default"
        case .conditionMet: "condition_met"
        case .conditionNotMet: "condition_not_met"
        case .timeout: "timeout"
        case .eventReceived: "event_received"
        case .other(let value): value
        }
    }
}

extension Resend.AutomationConnection {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case conditionMet
        case conditionNotMet
        case timeout
        case eventReceived
        case other(String)
    }
}
