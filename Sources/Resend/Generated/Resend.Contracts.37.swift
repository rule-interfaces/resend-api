public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Resend.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Automations: Automations.Interface, Sendable {
        public protocol Interface {
            var runs: Resend.API.Automations.Runs { get }
            func get(_ query: Resend.API.Automations.Request.GetQueryQuery) async throws(Resend.Failure) -> Resend.ListAutomationsResponse
            func create(_ request: Resend.API.Automations.Request.Create) async throws(Resend.Failure) -> Resend.CreateAutomationResponse
            func get(automationId: String) async throws(Resend.Failure) -> Resend.Automation
            func update(automationId: String, _ request: Resend.API.Automations.Request.Update) async throws(Resend.Failure) -> Resend.PatchAutomationResponse
            func delete(automationId: String) async throws(Resend.Failure) -> Resend.DeleteAutomationResponse
            func duplicate(automationId: String) async throws(Resend.Failure) -> Resend.DuplicateAutomationResponse
            func stop(automationId: String, _ request: Resend.API.Automations.Request.Stop) async throws(Resend.Failure) -> Resend.StopAutomationResponse
        }
    }
}

extension Resend.API.Automations: HTTP.Interface {}

extension Resend.API.Automations.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "automations"
        HTTP.Query.form(Resend.API.Automations.Request.GetQueryQuery.self)
    }
}

extension Resend.API.Automations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "automations"
        HTTP.Body.json(Resend.API.Automations.Request.Create.self)
    }
}

extension Resend.API.Automations.GetAutomationId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "automations"
        \.automationId
    }
}

extension Resend.API.Automations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "automations"
        \.automationId
        HTTP.Body.json(Resend.API.Automations.Request.Update.self)
    }
}

extension Resend.API.Automations.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "automations"
        \.automationId
    }
}

extension Resend.API.Automations.Duplicate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "automations"
        \.automationId
        "duplicate"
    }
}

extension Resend.API.Automations.Stop: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "automations"
        \.automationId
        "stop"
        HTTP.Body.json(Resend.API.Automations.Request.Stop.self)
    }
}

extension Resend.API.Automations {
    public enum Request {}
}

extension Resend.API.Automations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQueryQuery: Hashable, Sendable, Form.Coded {
        public var status: Resend.API.Automations.Request.GetQueryQuery.Status?
        public var limit: Int64?
        public var after: String?
        public var before: String?

        public init(status: Resend.API.Automations.Request.GetQueryQuery.Status? = nil, limit: Int64? = nil, after: String? = nil, before: String? = nil) {
            self.status = status
            self.limit = limit
            self.after = after
            self.before = before
        }
    }
}

extension Resend.API.Automations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var steps: [Resend.AutomationStep]
        public var connections: [Resend.AutomationConnection]
        public var status: Resend.API.Automations.Request.Create.Status?

        public init(name: String, steps: [Resend.AutomationStep], connections: [Resend.AutomationConnection], status: Resend.API.Automations.Request.Create.Status? = nil) {
            self.name = name
            self.steps = steps
            self.connections = connections
            self.status = status
        }
    }
}

extension Resend.API.Automations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var status: Resend.API.Automations.Request.Update.Status?
        public var steps: [Resend.AutomationStep]?
        public var connections: [Resend.AutomationConnection]?

        public init(name: String? = nil, status: Resend.API.Automations.Request.Update.Status? = nil, steps: [Resend.AutomationStep]? = nil, connections: [Resend.AutomationConnection]? = nil) {
            self.name = name
            self.status = status
            self.steps = steps
            self.connections = connections
        }
    }
}

extension Resend.API.Automations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Stop: Hashable, Sendable, JSON.Coded {
        public var drain: Bool?

        public init(drain: Bool? = nil) {
            self.drain = drain
        }
    }
}

extension Resend.API.Automations.Request.GetQueryQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded {
        case enabled
        case disabled
        case draining
    }
}

extension Resend.API.Automations.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case enabled
        case disabled
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "enabled": .enabled
                case "disabled": .disabled
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .enabled: "enabled"
            case .disabled: "disabled"
            case .other(let value): value
            }
        }
    }
}

extension Resend.API.Automations.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case enabled
        case disabled
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "enabled": .enabled
                case "disabled": .disabled
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .enabled: "enabled"
            case .disabled: "disabled"
            case .other(let value): value
            }
        }
    }
}
