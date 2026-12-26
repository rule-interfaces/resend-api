public import Resend_Types

extension Resend.Path.Inbox {
    public struct Labels: Sendable {
        package let contract: ResendContracts.API
        package let inboxId: String
    }
}

extension Resend.Path.Inbox {
    public var labels: Resend.Path.Inbox.Labels { .init(contract: contract, inboxId: inboxId) }
}

extension Resend.Path.Inbox.Labels {
    public func get() async throws(Resend.Failure) -> Resend.ListInboxLabelsResponseSuccess { try await self.contract.inboxes.labels.get(inboxId: self.inboxId) }

    public func create(name: String, color: String? = nil) async throws(Resend.Failure) -> Resend.CreateInboxLabelResponseSuccess {
        try await self.contract.inboxes.labels.create(inboxId: self.inboxId, ResendContracts.API.Inboxes.Labels.Request.Create(name: name, color: color))
    }
}
