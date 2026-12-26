public import Coder
public import IETF_RFC_9562
public import Resend_Types

extension Resend.Path.Inbox {
    public struct Label: Sendable {
        package let contract: ResendContracts.API
        package let inboxId: String
        package let labelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Resend.Path.Inbox {
    public func label(_ labelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Resend.Path.Inbox.Label { .init(contract: contract, inboxId: inboxId, labelId: labelId) }
}

extension Resend.Path.Inbox.Label {
    public func update(name: String? = nil, color: String? = nil) async throws(Resend.Failure) -> Resend.UpdateInboxLabelResponseSuccess {
        try await self.contract.inboxes.labels.update(inboxId: self.inboxId, labelId: self.labelId, ResendContracts.API.Inboxes.Labels.Request.Update(name: name, color: color))
    }

    public func delete() async throws(Resend.Failure) -> Resend.RemoveInboxLabelResponseSuccess { try await self.contract.inboxes.labels.delete(inboxId: self.inboxId, labelId: self.labelId) }
}
