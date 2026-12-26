public import Coder
public import IETF_RFC_9562
public import Resend_Types

extension Resend.Path.Inbox.Thread {
    public struct Email: Sendable {
        package let contract: ResendContracts.API
        package let inboxId: String
        package let threadId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let emailId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Resend.Path.Inbox.Thread {
    public func email(_ emailId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Resend.Path.Inbox.Thread.Email { .init(contract: contract, inboxId: inboxId, threadId: threadId, emailId: emailId) }
}

extension Resend.Path.Inbox.Thread.Email {
    public func get() async throws(Resend.Failure) -> Resend.GetInboxThreadEmailResponseSuccess {
        try await self.contract.inboxes.threads.emails.get(inboxId: self.inboxId, threadId: self.threadId, emailId: self.emailId)
    }

    public func reply(
        _ headers: ResendContracts.API.Inboxes.Threads.Emails.Request.ReplyHeaders,
        _ request: ResendContracts.API.Inboxes.Threads.Emails.Request.Reply
    ) async throws(Resend.Failure) -> Resend.ReplyInboxThreadEmailResponseSuccess {
        try await self.contract.inboxes.threads.emails.reply(inboxId: self.inboxId, threadId: self.threadId, emailId: self.emailId, headers, request)
    }

    public func forward(
        _ headers: ResendContracts.API.Inboxes.Threads.Emails.Request.ForwardHeaders,
        _ request: ResendContracts.API.Inboxes.Threads.Emails.Request.Forward
    ) async throws(Resend.Failure) -> Resend.ForwardInboxThreadEmailResponseSuccess {
        try await self.contract.inboxes.threads.emails.forward(inboxId: self.inboxId, threadId: self.threadId, emailId: self.emailId, headers, request)
    }
}
