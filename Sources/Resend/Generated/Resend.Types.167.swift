public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogSummary: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var createdAt: String?
        public var endpoint: String?
        public var method: Resend.LogSummary.Method?
        public var responseStatus: Int64?
        public var userAgent: String?

        public init(id: String? = nil, createdAt: String? = nil, endpoint: String? = nil, method: Resend.LogSummary.Method? = nil, responseStatus: Int64? = nil, userAgent: String? = nil) {
            self.id = id
            self.createdAt = createdAt
            self.endpoint = endpoint
            self.method = method
            self.responseStatus = responseStatus
            self.userAgent = userAgent
        }
    }
}

extension Resend.LogSummary {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case gET
        case pOST
        case pUT
        case dELETE
        case pATCH
        case oPTIONS
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "GET": .gET
                case "POST": .pOST
                case "PUT": .pUT
                case "DELETE": .dELETE
                case "PATCH": .pATCH
                case "OPTIONS": .oPTIONS
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .gET: "GET"
            case .pOST: "POST"
            case .pUT: "PUT"
            case .dELETE: "DELETE"
            case .pATCH: "PATCH"
            case .oPTIONS: "OPTIONS"
            case .other(let value): value
            }
        }
    }
}
