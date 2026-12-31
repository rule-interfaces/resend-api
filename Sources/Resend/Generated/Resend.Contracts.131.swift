public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_9562
public import Resend_Types

extension Resend.Path.Inbox {
    public struct Drafts: Sendable {
        package let contract: ResendContracts.API
        package let inboxId: String
    }
}

extension Resend.Path.Inbox {
    public var drafts: Resend.Path.Inbox.Drafts { .init(contract: contract, inboxId: inboxId) }
}

extension Resend.Path.Inbox.Drafts {
    public func get(limit: Int64? = nil, after: String? = nil, before: String? = nil) async throws(Resend.Failure) -> Resend.ListInboxDraftsResponseSuccess {
        try await self.contract.inboxes.drafts.get(inboxId: self.inboxId, ResendContracts.API.Inboxes.Drafts.Request.GetInboxIdQuery(limit: limit, after: after, before: before))
    }

    public func create(
        to: ResendContracts.API.Inboxes.Drafts.Request.Create.To? = nil,
        cc: ResendContracts.API.Inboxes.Drafts.Request.Create.Cc? = nil,
        bcc: ResendContracts.API.Inboxes.Drafts.Request.Create.Bcc? = nil,
        subject: String? = nil,
        html: String? = nil,
        text: String? = nil,
        attachments: [Resend.InboxDraftAttachmentInput]? = nil,
        threadId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        replyToEmailId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Resend.Failure) -> Resend.CreateInboxDraftResponseSuccess {
        try await self.contract.inboxes.drafts.create(
            inboxId: self.inboxId,
            ResendContracts.API.Inboxes.Drafts.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            ResendContracts.API.Inboxes.Drafts.Request.Create(
                to: to,
                cc: cc,
                bcc: bcc,
                subject: subject,
                html: html,
                text: text,
                attachments: attachments,
                threadId: threadId,
                replyToEmailId: replyToEmailId
            )
        ).body
    }

    public func createReply(
        to: ResendContracts.API.Inboxes.Drafts.Request.Create.To? = nil,
        cc: ResendContracts.API.Inboxes.Drafts.Request.Create.Cc? = nil,
        bcc: ResendContracts.API.Inboxes.Drafts.Request.Create.Bcc? = nil,
        subject: String? = nil,
        html: String? = nil,
        text: String? = nil,
        attachments: [Resend.InboxDraftAttachmentInput]? = nil,
        threadId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        replyToEmailId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Resend.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Resend.CreateInboxDraftResponseSuccess> {
        try await self.contract.inboxes.drafts.create(
            inboxId: self.inboxId,
            ResendContracts.API.Inboxes.Drafts.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            ResendContracts.API.Inboxes.Drafts.Request.Create(
                to: to,
                cc: cc,
                bcc: bcc,
                subject: subject,
                html: html,
                text: text,
                attachments: attachments,
                threadId: threadId,
                replyToEmailId: replyToEmailId
            )
        )
    }
}
