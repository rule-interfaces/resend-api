public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StopAutomationResponse: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var id: String?
        public var status: Resend.StopAutomationResponse.Status?

        public init(object: String? = nil, id: String? = nil, status: Resend.StopAutomationResponse.Status? = nil) {
            self.object = object
            self.id = id
            self.status = status
        }
    }
}

extension Resend.StopAutomationResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "draining": .draining
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .draining: "draining"
        case .other(let value): value
        }
    }
}

extension Resend.StopAutomationResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case draining
        case other(String)
    }
}
