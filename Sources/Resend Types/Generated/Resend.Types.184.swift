public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationSendEmailStepConfig: Hashable, Sendable, JSON.Coded {
        public var template: Resend.AutomationSendEmailStepConfig.Template
        public var subject: String?
        public var from: String?
        public var replyTo: String?
        public var topicId: String?

        public init(template: Resend.AutomationSendEmailStepConfig.Template, subject: String? = nil, from: String? = nil, replyTo: String? = nil, topicId: String? = nil) {
            self.template = template
            self.subject = subject
            self.from = from
            self.replyTo = replyTo
            self.topicId = topicId
        }
    }
}

extension Resend.AutomationSendEmailStepConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Template: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var variables: [String: Resend.TemplateVariableValue]?

        public init(id: String, variables: [String: Resend.TemplateVariableValue]? = nil) {
            self.id = id
            self.variables = variables
        }
    }
}
