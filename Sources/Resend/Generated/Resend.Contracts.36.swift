public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Resend.API.Automations {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Runs: Runs.Interface, Sendable {
        public protocol Interface {
            func get(automationId: String, _ query: Resend.API.Automations.Runs.Request.GetAutomationIdQueryQuery) async throws(Resend.Failure) -> Resend.ListAutomationRunsResponse
            func get(automationId: String, runId: String) async throws(Resend.Failure) -> Resend.AutomationRun
            func cancel(automationId: String, runId: String) async throws(Resend.Failure) -> Resend.CancelAutomationRunResponse
            func retry(automationId: String, runId: String) async throws(Resend.Failure) -> Resend.RetryAutomationRunResponse
        }
    }
}

extension Resend.API.Automations.Runs: HTTP.Interface {}

extension Resend.API.Automations.Runs.GetAutomationIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "automations"
        \.automationId
        "runs"
        HTTP.Query.form(Resend.API.Automations.Runs.Request.GetAutomationIdQueryQuery.self)
    }
}

extension Resend.API.Automations.Runs.GetAutomationIdRunId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "automations"
        \.automationId
        "runs"
        \.runId
    }
}

extension Resend.API.Automations.Runs.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "automations"
        \.automationId
        "runs"
        \.runId
        "cancel"
    }
}

extension Resend.API.Automations.Runs.Retry: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "automations"
        \.automationId
        "runs"
        \.runId
        "retry"
    }
}

extension Resend.API.Automations.Runs {
    public enum Request {}
}

extension Resend.API.Automations.Runs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAutomationIdQueryQuery: Hashable, Sendable, Form.Coded {
        public var status: String?
        public var limit: Int64?
        public var after: String?
        public var before: String?

        public init(status: String? = nil, limit: Int64? = nil, after: String? = nil, before: String? = nil) {
            self.status = status
            self.limit = limit
            self.after = after
            self.before = before
        }
    }
}
