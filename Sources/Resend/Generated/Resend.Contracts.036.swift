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
import JSON
import JSON_IETF_RFC_9562
public import Resend_Types

extension ResendContracts.API.Automations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Runs: Runs.Interface, Sendable {
        public protocol Interface {
            func get(
                automationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: ResendContracts.API.Automations.Runs.Request.GetAutomationIdQuery
            ) async throws(Resend.Failure) -> Resend.ListAutomationRunsResponse
            func get(automationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Resend.Failure) -> Resend.AutomationRun
            func cancel(automationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Resend.Failure) -> Resend.CancelAutomationRunResponse
            func retry(automationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Resend.Failure) -> Resend.RetryAutomationRunResponse
        }
    }
}

extension ResendContracts.API.Automations.Runs: HTTP.Interface {}

extension ResendContracts.API.Automations.Runs.GetAutomationIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "automations"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "runs"
        HTTP.Query.form(ResendContracts.API.Automations.Runs.Request.GetAutomationIdQuery.self)
    }
}

extension ResendContracts.API.Automations.Runs.GetAutomationIdRunId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "automations"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "runs"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension ResendContracts.API.Automations.Runs.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "automations"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "runs"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "cancel"
    }
}

extension ResendContracts.API.Automations.Runs.Retry: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "automations"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "runs"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "retry"
    }
}

extension ResendContracts.API.Automations.Runs {
    public enum Request {}
}

extension ResendContracts.API.Automations.Runs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAutomationIdQuery: Hashable, Sendable, Form.Coded {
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
