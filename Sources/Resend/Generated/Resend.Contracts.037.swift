public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Resend_Types

extension ResendContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Automations: Automations.Interface, Sendable {
        public protocol Interface {
            var runs: ResendContracts.API.Automations.Runs { get }
            func get(_ query: ResendContracts.API.Automations.Request.GetQuery) async throws(Resend.Failure) -> Resend.ListAutomationsResponse
            func create(_ request: ResendContracts.API.Automations.Request.Create) async throws(Resend.Failure) -> Resend.CreateAutomationResponse
            func get(automationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Resend.Failure) -> Resend.Automation
            func update(automationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: ResendContracts.API.Automations.Request.Update) async throws(Resend.Failure) -> Resend.PatchAutomationResponse
            func delete(automationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Resend.Failure) -> Resend.DeleteAutomationResponse
            func duplicate(automationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Resend.Failure) -> Resend.DuplicateAutomationResponse
            func stop(automationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: ResendContracts.API.Automations.Request.Stop) async throws(Resend.Failure) -> Resend.StopAutomationResponse
        }
    }
}

extension ResendContracts.API.Automations: HTTP.Interface {}

extension ResendContracts.API.Automations.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "automations"
        HTTP.Query.form(ResendContracts.API.Automations.Request.GetQuery.self)
    }
}

extension ResendContracts.API.Automations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "automations"
        HTTP.Body.json(ResendContracts.API.Automations.Request.Create.self)
    }
}

extension ResendContracts.API.Automations.GetAutomationId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "automations"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension ResendContracts.API.Automations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "automations"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(ResendContracts.API.Automations.Request.Update.self)
    }
}

extension ResendContracts.API.Automations.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "automations"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension ResendContracts.API.Automations.Duplicate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "automations"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "duplicate"
    }
}

extension ResendContracts.API.Automations.Stop: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "automations"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "stop"
        HTTP.Body.json(ResendContracts.API.Automations.Request.Stop.self)
    }
}

extension ResendContracts.API.Automations {
    public enum Request {}
}

extension ResendContracts.API.Automations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var status: ResendContracts.API.Automations.Request.GetQuery.Status?
        public var limit: Int64?
        public var after: String?
        public var before: String?

        public init(status: ResendContracts.API.Automations.Request.GetQuery.Status? = nil, limit: Int64? = nil, after: String? = nil, before: String? = nil) {
            self.status = status
            self.limit = limit
            self.after = after
            self.before = before
        }
    }
}

extension ResendContracts.API.Automations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var steps: [Resend.AutomationStep]
        public var connections: [Resend.AutomationConnection]
        public var status: ResendContracts.API.Automations.Request.Create.Status?

        public init(name: String, steps: [Resend.AutomationStep], connections: [Resend.AutomationConnection], status: ResendContracts.API.Automations.Request.Create.Status? = nil) {
            self.name = name
            self.steps = steps
            self.connections = connections
            self.status = status
        }
    }
}

extension ResendContracts.API.Automations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var status: ResendContracts.API.Automations.Request.Update.Status?
        public var steps: [Resend.AutomationStep]?
        public var connections: [Resend.AutomationConnection]?

        public init(
            name: String? = nil,
            status: ResendContracts.API.Automations.Request.Update.Status? = nil,
            steps: [Resend.AutomationStep]? = nil,
            connections: [Resend.AutomationConnection]? = nil
        ) {
            self.name = name
            self.status = status
            self.steps = steps
            self.connections = connections
        }
    }
}

extension ResendContracts.API.Automations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Stop: Hashable, Sendable, JSON.Coded {
        public var drain: Bool?

        public init(drain: Bool? = nil) {
            self.drain = drain
        }
    }
}

extension ResendContracts.API.Automations.Request.GetQuery.Status {
    public var description: String { rawValue }
}

extension ResendContracts.API.Automations.Request.GetQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case enabled
        case disabled
        case draining
    }
}

extension ResendContracts.API.Automations.Request.Create.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension ResendContracts.API.Automations.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}

extension ResendContracts.API.Automations.Request.Update.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension ResendContracts.API.Automations.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}
