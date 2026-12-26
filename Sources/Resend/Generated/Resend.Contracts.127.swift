public import Resend_Types

extension Resend.Path.Inbox {
    public struct Agent: Sendable {
        package let contract: ResendContracts.API
        package let inboxId: String
    }
}

extension Resend.Path.Inbox {
    public var agent: Resend.Path.Inbox.Agent { .init(contract: contract, inboxId: inboxId) }
}

extension Resend.Path.Inbox.Agent {
    public func get() async throws(Resend.Failure) -> Resend.GetInboxAgentResponseSuccess { try await self.contract.inboxes.agent.get(inboxId: self.inboxId) }

    public func update(
        instructions: String? = nil,
        tone: ResendContracts.API.Inboxes.Agent.Request.Update.Tone? = nil,
        actions: [ResendContracts.API.Inboxes.Agent.Request.Update.Actions]? = nil
    ) async throws(Resend.Failure) -> Resend.UpdateInboxAgentResponseSuccess {
        try await self.contract.inboxes.agent.update(inboxId: self.inboxId, ResendContracts.API.Inboxes.Agent.Request.Update(instructions: instructions, tone: tone, actions: actions))
    }
}
