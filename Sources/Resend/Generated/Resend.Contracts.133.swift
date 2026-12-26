public import Coder
public import IETF_RFC_9562
public import Resend_Types

extension Resend.Path.Inbox {
    public struct Thread: Sendable {
        package let contract: ResendContracts.API
        package let inboxId: String
        package let threadId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Resend.Path.Inbox {
    public func thread(_ threadId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Resend.Path.Inbox.Thread { .init(contract: contract, inboxId: inboxId, threadId: threadId) }
}

extension Resend.Path.Inbox.Thread {
    public func get() async throws(Resend.Failure) -> Resend.GetInboxThreadResponseSuccess { try await self.contract.inboxes.threads.get(inboxId: self.inboxId, threadId: self.threadId) }

    public func update(read: Bool? = nil, folder: ResendContracts.API.Inboxes.Threads.Request.Update.Folder? = nil) async throws(Resend.Failure) -> Resend.UpdateInboxThreadResponseSuccess {
        try await self.contract.inboxes.threads.update(inboxId: self.inboxId, threadId: self.threadId, ResendContracts.API.Inboxes.Threads.Request.Update(read: read, folder: folder))
    }

    public func delete() async throws(Resend.Failure) -> Resend.RemoveInboxThreadResponseSuccess { try await self.contract.inboxes.threads.delete(inboxId: self.inboxId, threadId: self.threadId) }
}
