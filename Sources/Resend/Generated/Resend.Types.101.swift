public import JSON

extension Resend {
    public enum AutomationStep: Hashable, Sendable, JSON.Coded {
        indirect case automationSendEmailStep(Resend.AutomationSendEmailStep)
        indirect case automationContactUpdateStep(Resend.AutomationContactUpdateStep)
        indirect case automationGenericStep(Resend.AutomationGenericStep)
        case other(JSON)
        public static var coder: Resend.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("send_email") { return .automationSendEmailStep(try Resend.AutomationSendEmailStep.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("contact_update") { return .automationContactUpdateStep(try Resend.AutomationContactUpdateStep.coder.parse(json: json)) }
                    if json.isObject && Resend.has(json, ["key", "type", "config"]) { return .automationGenericStep(try Resend.AutomationGenericStep.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .automationSendEmailStep(let value): try Resend.AutomationSendEmailStep.coder.json(value)
                    case .automationContactUpdateStep(let value): try Resend.AutomationContactUpdateStep.coder.json(value)
                    case .automationGenericStep(let value): try Resend.AutomationGenericStep.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
