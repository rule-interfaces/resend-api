public import Coder
public import IETF_RFC_9562
public import Resend_Types

extension Resend.Path.Inbox.Thread {
    public struct Label: Sendable {
        package let contract: ResendContracts.API
        package let inboxId: String
        package let threadId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let labelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Resend.Path.Inbox.Thread {
    public func label(_ labelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Resend.Path.Inbox.Thread.Label { .init(contract: contract, inboxId: inboxId, threadId: threadId, labelId: labelId) }
}

extension Resend.Path.Inbox.Thread.Label {
    public func delete() async throws(Resend.Failure) -> Resend.RemoveInboxThreadLabelResponseSuccess {
        try await self.contract.inboxes.threads.labels.delete(inboxId: self.inboxId, threadId: self.threadId, labelId: self.labelId)
    }
}
