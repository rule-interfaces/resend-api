public import Resend_Types

extension Resend.Path {
    public struct Inbox: Sendable {
        package let contract: ResendContracts.API
        package let inboxId: String
    }
}

extension Resend.Path {
    public func inbox(_ inboxId: String) -> Resend.Path.Inbox { .init(contract: contract, inboxId: inboxId) }
}

extension Resend.Path.Inbox {
    public func get() async throws(Resend.Failure) -> Resend.GetInboxResponseSuccess { try await self.contract.inboxes.get(inboxId: self.inboxId) }

    public func update(name: String? = nil, fromName: String? = nil) async throws(Resend.Failure) -> Resend.UpdateInboxResponseSuccess {
        try await self.contract.inboxes.update(inboxId: self.inboxId, ResendContracts.API.Inboxes.Request.Update(name: name, fromName: fromName))
    }

    public func delete() async throws(Resend.Failure) -> Resend.RemoveInboxResponseSuccess { try await self.contract.inboxes.delete(inboxId: self.inboxId) }
}
