public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetContactTopicsResponseSuccess: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var hasMore: Bool?
        public var data: [Resend.GetContactTopicsResponseSuccess.Data]?

        public init(object: String? = nil, hasMore: Bool? = nil, data: [Resend.GetContactTopicsResponseSuccess.Data]? = nil) {
            self.object = object
            self.hasMore = hasMore
            self.data = data
        }
    }
}

extension Resend.GetContactTopicsResponseSuccess.Data.Subscription {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "opt_in": .optIn
            case "opt_out": .optOut
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .optIn: "opt_in"
        case .optOut: "opt_out"
        case .other(let value): value
        }
    }
}

extension Resend.GetContactTopicsResponseSuccess.Data {
    public enum Subscription: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case optIn
        case optOut
        case other(String)
    }
}

extension Resend.GetContactTopicsResponseSuccess {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var description: String?
        public var subscription: Resend.GetContactTopicsResponseSuccess.Data.Subscription?
        public var createdAt: String?

        public init(id: String? = nil, name: String? = nil, description: String? = nil, subscription: Resend.GetContactTopicsResponseSuccess.Data.Subscription? = nil, createdAt: String? = nil) {
            self.id = id
            self.name = name
            self.description = description
            self.subscription = subscription
            self.createdAt = createdAt
        }
    }
}
