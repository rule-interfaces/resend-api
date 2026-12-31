public import Coder
public import IETF_RFC_9562
public import Resend_Types

extension Resend.Path.Inbox {
    public struct Draft: Sendable {
        package let contract: ResendContracts.API
        package let inboxId: String
        package let draftId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Resend.Path.Inbox {
    public func draft(_ draftId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Resend.Path.Inbox.Draft { .init(contract: contract, inboxId: inboxId, draftId: draftId) }
}

extension Resend.Path.Inbox.Draft {
    public func get() async throws(Resend.Failure) -> Resend.GetInboxDraftResponseSuccess { try await self.contract.inboxes.drafts.get(inboxId: self.inboxId, draftId: self.draftId) }

    public func update(
        to: ResendContracts.API.Inboxes.Drafts.Request.Update.To? = nil,
        cc: ResendContracts.API.Inboxes.Drafts.Request.Update.Cc? = nil,
        bcc: ResendContracts.API.Inboxes.Drafts.Request.Update.Bcc? = nil,
        subject: String? = nil,
        html: String? = nil,
        text: String? = nil,
        attachments: [Resend.InboxDraftAttachmentInput]? = nil
    ) async throws(Resend.Failure) -> Resend.UpdateInboxDraftResponseSuccess {
        try await self.contract.inboxes.drafts.update(
            inboxId: self.inboxId,
            draftId: self.draftId,
            ResendContracts.API.Inboxes.Drafts.Request.Update(to: to, cc: cc, bcc: bcc, subject: subject, html: html, text: text, attachments: attachments)
        )
    }

    public func delete() async throws(Resend.Failure) -> Resend.RemoveInboxDraftResponseSuccess { try await self.contract.inboxes.drafts.delete(inboxId: self.inboxId, draftId: self.draftId) }

    public func send(headers: [String: String]? = nil, idempotencyKey: String? = nil) async throws(Resend.Failure) -> Resend.SendInboxDraftResponseSuccess {
        try await self.contract.inboxes.drafts.send(
            inboxId: self.inboxId,
            draftId: self.draftId,
            ResendContracts.API.Inboxes.Drafts.Request.SendHeaders(idempotencyKey: idempotencyKey),
            ResendContracts.API.Inboxes.Drafts.Request.Send(headers: headers)
        )
    }
}
