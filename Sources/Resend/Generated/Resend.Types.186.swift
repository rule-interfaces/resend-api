public import JSON

extension Resend {
    public enum TemplateVariableValue: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case variableRef(Resend.VariableRef)
        indirect case object([String: String])
        indirect case list([Resend.TemplateVariableValue.List])
        case other(JSON)
        public static var coder: Resend.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && Resend.has(json, ["var"]) { return .variableRef(try Resend.VariableRef.coder.parse(json: json)) }
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isObject { return .object(try JSON.Dictionary(String.coder).parse(json: json)) }
                    if json.isArray { return .list(try JSON.Array(Resend.TemplateVariableValue.List.coder).parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .variableRef(let value): try Resend.VariableRef.coder.json(value)
                    case .object(let value): try JSON.Dictionary(String.coder).json(value)
                    case .list(let value): try JSON.Array(Resend.TemplateVariableValue.List.coder).json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Resend.TemplateVariableValue {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object([String: String])
        case other(JSON)
        public static var coder: Resend.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isObject { return .object(try JSON.Dictionary(String.coder).parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .object(let value): try JSON.Dictionary(String.coder).json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
