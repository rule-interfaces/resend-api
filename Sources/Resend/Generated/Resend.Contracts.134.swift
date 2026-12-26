public import Coder
public import IETF_RFC_9562
public import Resend_Types

extension Resend.Path.Inbox.Thread {
    public struct Labels: Sendable {
        package let contract: ResendContracts.API
        package let inboxId: String
        package let threadId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Resend.Path.Inbox.Thread {
    public var labels: Resend.Path.Inbox.Thread.Labels { .init(contract: contract, inboxId: inboxId, threadId: threadId) }
}

extension Resend.Path.Inbox.Thread.Labels {
    public func create(labels: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]) async throws(Resend.Failure) -> Resend.AddInboxThreadLabelsResponseSuccess {
        try await self.contract.inboxes.threads.labels.create(inboxId: self.inboxId, threadId: self.threadId, ResendContracts.API.Inboxes.Threads.Labels.Request.Create(labels: labels))
    }

    public func replace(labels: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]) async throws(Resend.Failure) -> Resend.SetInboxThreadLabelsResponseSuccess {
        try await self.contract.inboxes.threads.labels.replace(inboxId: self.inboxId, threadId: self.threadId, ResendContracts.API.Inboxes.Threads.Labels.Request.Replace(labels: labels))
    }
}
