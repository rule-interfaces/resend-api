public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DomainCapabilities: Hashable, Sendable, JSON.Coded {
        public var sending: Resend.DomainCapabilities.Sending?
        public var receiving: Resend.DomainCapabilities.Receiving?

        public init(sending: Resend.DomainCapabilities.Sending? = nil, receiving: Resend.DomainCapabilities.Receiving? = nil) {
            self.sending = sending
            self.receiving = receiving
        }
    }
}

extension Resend.DomainCapabilities.Sending {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension Resend.DomainCapabilities.Receiving {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension Resend.DomainCapabilities {
    public enum Sending: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}

extension Resend.DomainCapabilities {
    public enum Receiving: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}
