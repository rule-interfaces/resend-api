public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationSendEmailStep: Hashable, Sendable, JSON.Coded {
        public var key: String
        public let type: Resend.AutomationSendEmailStep.TypeValue
        public var config: Resend.AutomationSendEmailStepConfig

        public init(key: String, config: Resend.AutomationSendEmailStepConfig) {
            self.key = key
            self.config = config
            self.type = .sendEmail
        }

        private init(key: String, type: Resend.AutomationSendEmailStep.TypeValue, config: Resend.AutomationSendEmailStepConfig) {
            self.key = key
            self.type = type
            self.config = config
        }
    }
}

extension Resend.AutomationSendEmailStep.TypeValue {
    public var description: String { rawValue }
}

extension Resend.AutomationSendEmailStep {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sendEmail = "send_email"
    }
}
