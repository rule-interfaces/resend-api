public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationContactUpdateStep: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var type: String
        public var config: Resend.AutomationContactUpdateStepConfig

        public init(key: String, type: String, config: Resend.AutomationContactUpdateStepConfig) {
            self.key = key
            self.type = type
            self.config = config
        }
    }
}
