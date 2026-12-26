public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DomainConnectLink: Hashable, Sendable, JSON.Coded {
        public var purpose: Resend.DomainConnectLink.Purpose
        public var url: String

        public init(purpose: Resend.DomainConnectLink.Purpose, url: String) {
            self.purpose = purpose
            self.url = url
        }
    }
}

extension Resend.DomainConnectLink.Purpose {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "mail": .mail
            case "tracking": .tracking
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mail: "mail"
        case .tracking: "tracking"
        case .other(let value): value
        }
    }
}

extension Resend.DomainConnectLink {
    public enum Purpose: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mail
        case tracking
        case other(String)
    }
}
