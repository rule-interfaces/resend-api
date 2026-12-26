public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationListItem: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var status: Resend.AutomationListItem.Status?
        public var createdAt: String?
        public var updatedAt: String?

        public init(id: String? = nil, name: String? = nil, status: Resend.AutomationListItem.Status? = nil, createdAt: String? = nil, updatedAt: String? = nil) {
            self.id = id
            self.name = name
            self.status = status
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension Resend.AutomationListItem.Status {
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

extension Resend.AutomationListItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case draining
        case other(String)
    }
}
