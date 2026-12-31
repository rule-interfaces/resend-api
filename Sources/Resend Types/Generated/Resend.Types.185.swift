public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationContactUpdateStepConfig: Hashable, Sendable, JSON.Coded {
        public var firstName: Resend.AutomationContactUpdateStepConfig.FirstName?
        public var lastName: Resend.AutomationContactUpdateStepConfig.LastName?
        public var unsubscribed: Resend.AutomationContactUpdateStepConfig.Unsubscribed?
        public var properties: [String: Resend.AutomationContactUpdateStepConfig.Properties]?

        public init(
            firstName: Resend.AutomationContactUpdateStepConfig.FirstName? = nil,
            lastName: Resend.AutomationContactUpdateStepConfig.LastName? = nil,
            unsubscribed: Resend.AutomationContactUpdateStepConfig.Unsubscribed? = nil,
            properties: [String: Resend.AutomationContactUpdateStepConfig.Properties]? = nil
        ) {
            self.firstName = firstName
            self.lastName = lastName
            self.unsubscribed = unsubscribed
            self.properties = properties
        }
    }
}

extension Resend.AutomationContactUpdateStepConfig.FirstName {
    public static var coder: Resend.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Resend.has(json, ["var"]) { return .variableRef(try Resend.VariableRef.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .variableRef(let value): try Resend.VariableRef.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Resend.AutomationContactUpdateStepConfig.LastName {
    public static var coder: Resend.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Resend.has(json, ["var"]) { return .variableRef(try Resend.VariableRef.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .variableRef(let value): try Resend.VariableRef.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Resend.AutomationContactUpdateStepConfig.Unsubscribed {
    public static var coder: Resend.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Resend.has(json, ["var"]) { return .variableRef(try Resend.VariableRef.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .variableRef(let value): try Resend.VariableRef.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Resend.AutomationContactUpdateStepConfig.Properties {
    public static var coder: Resend.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Resend.has(json, ["var"]) { return .variableRef(try Resend.VariableRef.coder.parse(json: json)) }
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
                case .variableRef(let value): try Resend.VariableRef.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Resend.AutomationContactUpdateStepConfig {
    public enum FirstName: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case variableRef(Resend.VariableRef)
        case other(JSON)
    }
}

extension Resend.AutomationContactUpdateStepConfig {
    public enum LastName: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case variableRef(Resend.VariableRef)
        case other(JSON)
    }
}

extension Resend.AutomationContactUpdateStepConfig {
    public enum Unsubscribed: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case variableRef(Resend.VariableRef)
        case other(JSON)
    }
}

extension Resend.AutomationContactUpdateStepConfig {
    public enum Properties: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        indirect case variableRef(Resend.VariableRef)
        case other(JSON)
    }
}
