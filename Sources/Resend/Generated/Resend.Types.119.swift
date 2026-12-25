public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSuppressionResponseSuccess: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var id: String?
        public var email: String?
        public var origin: Resend.GetSuppressionResponseSuccess.Origin?
        public var sourceId: String?
        public var createdAt: String?

        public init(object: String? = nil, id: String? = nil, email: String? = nil, origin: Resend.GetSuppressionResponseSuccess.Origin? = nil, sourceId: String? = nil, createdAt: String? = nil) {
            self.object = object
            self.id = id
            self.email = email
            self.origin = origin
            self.sourceId = sourceId
            self.createdAt = createdAt
        }
    }
}

extension Resend.GetSuppressionResponseSuccess {
    public enum Origin: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case bounce
        case complaint
        case manual
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "bounce": .bounce
                case "complaint": .complaint
                case "manual": .manual
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .bounce: "bounce"
            case .complaint: "complaint"
            case .manual: "manual"
            case .other(let value): value
            }
        }
    }
}
