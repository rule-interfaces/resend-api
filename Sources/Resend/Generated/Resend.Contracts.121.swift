public import Coder
public import IETF_RFC_9562
public import Resend_Types

extension Resend.Path {
    public struct Automation: Sendable {
        package let contract: ResendContracts.API
        package let automationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Resend.Path {
    public func automation(_ automationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Resend.Path.Automation { .init(contract: contract, automationId: automationId) }
}

extension Resend.Path.Automation {
    public func get() async throws(Resend.Failure) -> Resend.Automation { try await self.contract.automations.get(automationId: self.automationId) }

    public func update(
        name: String? = nil,
        status: ResendContracts.API.Automations.Request.Update.Status? = nil,
        steps: [Resend.AutomationStep]? = nil,
        connections: [Resend.AutomationConnection]? = nil
    ) async throws(Resend.Failure) -> Resend.PatchAutomationResponse {
        try await self.contract.automations.update(automationId: self.automationId, ResendContracts.API.Automations.Request.Update(name: name, status: status, steps: steps, connections: connections))
    }

    public func delete() async throws(Resend.Failure) -> Resend.DeleteAutomationResponse { try await self.contract.automations.delete(automationId: self.automationId) }

    public func duplicate() async throws(Resend.Failure) -> Resend.DuplicateAutomationResponse { try await self.contract.automations.duplicate(automationId: self.automationId) }

    public func stop(drain: Bool? = nil) async throws(Resend.Failure) -> Resend.StopAutomationResponse {
        try await self.contract.automations.stop(automationId: self.automationId, ResendContracts.API.Automations.Request.Stop(drain: drain))
    }
}
