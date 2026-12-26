public import Coder
public import IETF_RFC_9562
public import Resend_Types

extension Resend.Path.Automation {
    public struct Run: Sendable {
        package let contract: ResendContracts.API
        package let automationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Resend.Path.Automation {
    public func run(_ runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Resend.Path.Automation.Run { .init(contract: contract, automationId: automationId, runId: runId) }
}

extension Resend.Path.Automation.Run {
    public func get() async throws(Resend.Failure) -> Resend.AutomationRun { try await self.contract.automations.runs.get(automationId: self.automationId, runId: self.runId) }

    public func cancel() async throws(Resend.Failure) -> Resend.CancelAutomationRunResponse { try await self.contract.automations.runs.cancel(automationId: self.automationId, runId: self.runId) }

    public func retry() async throws(Resend.Failure) -> Resend.RetryAutomationRunResponse { try await self.contract.automations.runs.retry(automationId: self.automationId, runId: self.runId) }
}
