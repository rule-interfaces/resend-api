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
        cc: ResendContracts.API.Inboxes.Threads.Emails.Request.Reply.Cc? = nil,
        bcc: ResendContracts.API.Inboxes.Threads.Emails.Request.Reply.Bcc? = nil,
        html: String? = nil,
        text: String? = nil,
        subject: String? = nil,
        replyAll: Bool? = nil,
        attachments: [Resend.Attachment]? = nil,
        headers: [String: String]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Resend.Failure) -> Resend.ReplyInboxThreadEmailResponseSuccess {
        try await self.contract.inboxes.threads.emails.reply(
            inboxId: self.inboxId,
            threadId: self.threadId,
            emailId: self.emailId,
            ResendContracts.API.Inboxes.Threads.Emails.Request.ReplyHeaders(idempotencyKey: idempotencyKey),
            ResendContracts.API.Inboxes.Threads.Emails.Request.Reply(cc: cc, bcc: bcc, html: html, text: text, subject: subject, replyAll: replyAll, attachments: attachments, headers: headers)
        )
    }

    public func forward(
        to: ResendContracts.API.Inboxes.Threads.Emails.Request.Forward.To,
        cc: ResendContracts.API.Inboxes.Threads.Emails.Request.Forward.Cc? = nil,
        bcc: ResendContracts.API.Inboxes.Threads.Emails.Request.Forward.Bcc? = nil,
        html: String? = nil,
        text: String? = nil,
        subject: String? = nil,
        attachments: [Resend.Attachment]? = nil,
        headers: [String: String]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Resend.Failure) -> Resend.ForwardInboxThreadEmailResponseSuccess {
        try await self.contract.inboxes.threads.emails.forward(
            inboxId: self.inboxId,
            threadId: self.threadId,
            emailId: self.emailId,
            ResendContracts.API.Inboxes.Threads.Emails.Request.ForwardHeaders(idempotencyKey: idempotencyKey),
            ResendContracts.API.Inboxes.Threads.Emails.Request.Forward(to: to, cc: cc, bcc: bcc, html: html, text: text, subject: subject, attachments: attachments, headers: headers)
        )
    }
}
