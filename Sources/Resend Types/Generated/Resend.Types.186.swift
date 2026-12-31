public import JSON

extension Resend {
    public enum TemplateVariableValue: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        indirect case variableRef(Resend.VariableRef)
        indirect case fixedObject([String: Resend.TemplateVariableValue.FixedObject])
        indirect case list([Resend.TemplateVariableValue.List])
        case other(JSON)
    }
}

extension Resend.TemplateVariableValue.FixedObject {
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

extension Resend.TemplateVariableValue.List.Object {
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

extension Resend.TemplateVariableValue.List {
    public static var coder: Resend.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.Dictionary(Resend.TemplateVariableValue.List.Object.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .object(let value): try JSON.Dictionary(Resend.TemplateVariableValue.List.Object.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Resend.TemplateVariableValue.List {
    public enum Object: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension Resend.TemplateVariableValue {
    public static var coder: Resend.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Resend.has(json, ["var"]) { return .variableRef(try Resend.VariableRef.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isObject { return .fixedObject(try JSON.Dictionary(Resend.TemplateVariableValue.FixedObject.coder).parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Resend.TemplateVariableValue.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .variableRef(let value): try Resend.VariableRef.coder.json(value)
                case .fixedObject(let value): try JSON.Dictionary(Resend.TemplateVariableValue.FixedObject.coder).json(value)
                case .list(let value): try JSON.Array(Resend.TemplateVariableValue.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Resend.TemplateVariableValue {
    public enum FixedObject: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension Resend.TemplateVariableValue {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        indirect case object([String: Resend.TemplateVariableValue.List.Object])
        case other(JSON)
    }
}
