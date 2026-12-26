public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListSuppressionsResponseSuccess: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var hasMore: Bool?
        public var data: [Resend.ListSuppressionsResponseSuccess.Data]?

        public init(object: String? = nil, hasMore: Bool? = nil, data: [Resend.ListSuppressionsResponseSuccess.Data]? = nil) {
            self.object = object
            self.hasMore = hasMore
            self.data = data
        }
    }
}

extension Resend.ListSuppressionsResponseSuccess.Data.Origin {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bounce": .bounce
            case "complaint": .complaint
            case "manual": .manual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bounce: "bounce"
        case .complaint: "complaint"
        case .manual: "manual"
        case .other(let value): value
        }
    }
}

extension Resend.ListSuppressionsResponseSuccess.Data {
    public enum Origin: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bounce
        case complaint
        case manual
        case other(String)
    }
}

extension Resend.ListSuppressionsResponseSuccess {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var email: String?
        public var origin: Resend.ListSuppressionsResponseSuccess.Data.Origin?
        public var sourceId: String?
        public var createdAt: String?

        public init(id: String? = nil, email: String? = nil, origin: Resend.ListSuppressionsResponseSuccess.Data.Origin? = nil, sourceId: String? = nil, createdAt: String? = nil) {
            self.id = id
            self.email = email
            self.origin = origin
            self.sourceId = sourceId
            self.createdAt = createdAt
        }
    }
}
