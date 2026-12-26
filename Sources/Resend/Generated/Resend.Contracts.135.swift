public import Coder
public import IETF_RFC_9562
public import Resend_Types

extension Resend.Path.Inbox.Thread {
    public struct Emails: Sendable {
        package let contract: ResendContracts.API
        package let inboxId: String
        package let threadId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Resend.Path.Inbox.Thread {
    public var emails: Resend.Path.Inbox.Thread.Emails { .init(contract: contract, inboxId: inboxId, threadId: threadId) }
}

extension Resend.Path.Inbox.Thread.Emails {
    public func get(limit: Int64? = nil, after: String? = nil, before: String? = nil) async throws(Resend.Failure) -> Resend.ListInboxThreadEmailsResponseSuccess {
        try await self.contract.inboxes.threads.emails.get(
            inboxId: self.inboxId,
            threadId: self.threadId,
            ResendContracts.API.Inboxes.Threads.Emails.Request.GetInboxIdThreadIdQuery(limit: limit, after: after, before: before)
        )
    }
}
