public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListTopicsResponseSuccess: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var hasMore: Bool?
        public var data: [Resend.ListTopicsResponseSuccess.Data]?

        public init(object: String? = nil, hasMore: Bool? = nil, data: [Resend.ListTopicsResponseSuccess.Data]? = nil) {
            self.object = object
            self.hasMore = hasMore
            self.data = data
        }
    }
}

extension Resend.ListTopicsResponseSuccess.Data.DefaultSubscription {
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

extension Resend.ListTopicsResponseSuccess.Data.Visibility {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "public": .`public`
            case "private": .`private`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`public`: "public"
        case .`private`: "private"
        case .other(let value): value
        }
    }
}

extension Resend.ListTopicsResponseSuccess.Data {
    public enum DefaultSubscription: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case optIn
        case optOut
        case other(String)
    }
}

extension Resend.ListTopicsResponseSuccess.Data {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `public`
        case `private`
        case other(String)
    }
}

extension Resend.ListTopicsResponseSuccess {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var description: String?
        public var defaultSubscription: Resend.ListTopicsResponseSuccess.Data.DefaultSubscription?
        public var visibility: Resend.ListTopicsResponseSuccess.Data.Visibility?
        public var createdAt: String?

        public init(
            id: String? = nil,
            name: String? = nil,
            description: String? = nil,
            defaultSubscription: Resend.ListTopicsResponseSuccess.Data.DefaultSubscription? = nil,
            visibility: Resend.ListTopicsResponseSuccess.Data.Visibility? = nil,
            createdAt: String? = nil
        ) {
            self.id = id
            self.name = name
            self.description = description
            self.defaultSubscription = defaultSubscription
            self.visibility = visibility
            self.createdAt = createdAt
        }
    }
}
