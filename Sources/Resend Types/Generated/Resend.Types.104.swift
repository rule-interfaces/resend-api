public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Automation: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var id: String?
        public var name: String?
        public var status: Resend.Automation.Status?
        public var createdAt: String?
        public var updatedAt: String?
        public var steps: [Resend.AutomationStepResponse]?
        public var connections: [Resend.AutomationConnection]?

        public init(
            object: String? = nil,
            id: String? = nil,
            name: String? = nil,
            status: Resend.Automation.Status? = nil,
            createdAt: String? = nil,
            updatedAt: String? = nil,
            steps: [Resend.AutomationStepResponse]? = nil,
            connections: [Resend.AutomationConnection]? = nil
        ) {
            self.object = object
            self.id = id
            self.name = name
            self.status = status
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.steps = steps
            self.connections = connections
        }
    }
}

extension Resend.Automation.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            case "draining": .draining
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .draining: "draining"
        case .other(let value): value
        }
    }
}

extension Resend.Automation {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case draining
        case other(String)
    }
}
