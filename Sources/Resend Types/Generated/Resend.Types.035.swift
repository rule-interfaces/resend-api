public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemplateVariableInput: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var type: Resend.TemplateVariableInput.TypeValue
        public var fallbackValue: Resend.TemplateVariableInput.FallbackValue?

        public init(key: String, type: Resend.TemplateVariableInput.TypeValue, fallbackValue: Resend.TemplateVariableInput.FallbackValue? = nil) {
            self.key = key
            self.type = type
            self.fallbackValue = fallbackValue
        }
    }
}

extension Resend.TemplateVariableInput.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "string": .string
            case "number": .number
            case "boolean": .boolean
            case "object": .object
            case "list": .list
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .string: "string"
        case .number: "number"
        case .boolean: "boolean"
        case .object: "object"
        case .list: "list"
        case .other(let value): value
        }
    }
}

extension Resend.TemplateVariableInput.FallbackValue {
    public static var coder: Resend.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(JSON.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .object(let value): try JSON.coder.json(value)
                case .list(let value): try JSON.Array(JSON.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Resend.TemplateVariableInput {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case number
        case boolean
        case object
        case list
        case other(String)
    }
}

extension Resend.TemplateVariableInput {
    public enum FallbackValue: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        indirect case object(JSON)
        indirect case list([JSON])
        case other(JSON)
    }
}
