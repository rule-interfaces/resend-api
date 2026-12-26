public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetTopicResponseSuccess: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var object: String?
        public var name: String?
        public var description: String?
        public var defaultSubscription: Resend.GetTopicResponseSuccess.DefaultSubscription?
        public var visibility: Resend.GetTopicResponseSuccess.Visibility?
        public var createdAt: String?

        public init(
            id: String? = nil,
            object: String? = nil,
            name: String? = nil,
            description: String? = nil,
            defaultSubscription: Resend.GetTopicResponseSuccess.DefaultSubscription? = nil,
            visibility: Resend.GetTopicResponseSuccess.Visibility? = nil,
            createdAt: String? = nil
        ) {
            self.id = id
            self.object = object
            self.name = name
            self.description = description
            self.defaultSubscription = defaultSubscription
            self.visibility = visibility
            self.createdAt = createdAt
        }
    }
}

extension Resend.GetTopicResponseSuccess.DefaultSubscription {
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

extension Resend.GetTopicResponseSuccess.Visibility {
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

extension Resend.GetTopicResponseSuccess {
    public enum DefaultSubscription: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case optIn
        case optOut
        case other(String)
    }
}

extension Resend.GetTopicResponseSuccess {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `public`
        case `private`
        case other(String)
    }
}
