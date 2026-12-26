public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationContactUpdateStep: Hashable, Sendable, JSON.Coded {
        public var key: String
        public let type: Resend.AutomationContactUpdateStep.TypeValue
        public var config: Resend.AutomationContactUpdateStepConfig

        public init(key: String, config: Resend.AutomationContactUpdateStepConfig) {
            self.key = key
            self.config = config
            self.type = .contactUpdate
        }

        private init(key: String, type: Resend.AutomationContactUpdateStep.TypeValue, config: Resend.AutomationContactUpdateStepConfig) {
            self.key = key
            self.type = type
            self.config = config
        }
    }
}

extension Resend.AutomationContactUpdateStep.TypeValue {
    public var description: String { rawValue }
}

extension Resend.AutomationContactUpdateStep {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case contactUpdate = "contact_update"
    }
}
