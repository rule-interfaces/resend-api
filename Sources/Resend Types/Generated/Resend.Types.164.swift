public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemplateVariable: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var type: Resend.TemplateVariable.TypeValue
        public var id: String?
        public var fallbackValue: String?
        public var createdAt: String?
        public var updatedAt: String?

        public init(key: String, type: Resend.TemplateVariable.TypeValue, id: String? = nil, fallbackValue: String? = nil, createdAt: String? = nil, updatedAt: String? = nil) {
            self.key = key
            self.type = type
            self.id = id
            self.fallbackValue = fallbackValue
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension Resend.TemplateVariable.TypeValue {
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

extension Resend.TemplateVariable {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case number
        case boolean
        case object
        case list
        case other(String)
    }
}
