public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetContactPropertyResponseSuccess: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var id: String?
        public var key: String?
        public var type: String?
        public var fallbackValue: Resend.GetContactPropertyResponseSuccess.FallbackValue?
        public var createdAt: String?

        public init(
            object: String? = nil,
            id: String? = nil,
            key: String? = nil,
            type: String? = nil,
            fallbackValue: Resend.GetContactPropertyResponseSuccess.FallbackValue? = nil,
            createdAt: String? = nil
        ) {
            self.object = object
            self.id = id
            self.key = key
            self.type = type
            self.fallbackValue = fallbackValue
            self.createdAt = createdAt
        }
    }
}

extension Resend.GetContactPropertyResponseSuccess {
    public enum FallbackValue: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
        public static var coder: Resend.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                    if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .number(let value): try Double.coder.json(value)
                    case .flag(let value): try Bool.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
