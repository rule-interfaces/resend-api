public import Resend_Types

extension Resend.Path {
    public struct Emails: Sendable {
        package let contract: ResendContracts.API
    }
}

extension Resend.Path {
    public var emails: Resend.Path.Emails { .init(contract: contract) }
}

extension Resend.Path.Emails {
    public func get(limit: Int64? = nil, after: String? = nil, before: String? = nil) async throws(Resend.Failure) -> Resend.ListEmailsResponse {
        try await self.contract.emails.get(ResendContracts.API.Emails.Request.GetQuery(limit: limit, after: after, before: before))
    }

    public func create(
        from: String,
        to: ResendContracts.API.Emails.Request.Create.To,
        subject: String,
        bcc: ResendContracts.API.Emails.Request.Create.Bcc? = nil,
        cc: ResendContracts.API.Emails.Request.Create.Cc? = nil,
        replyTo: ResendContracts.API.Emails.Request.Create.ReplyTo? = nil,
        html: String? = nil,
        text: String? = nil,
        template: ResendContracts.API.Emails.Request.Create.Template? = nil,
        headers: [String: String]? = nil,
        scheduledAt: String? = nil,
        attachments: [Resend.Attachment]? = nil,
        tags: [Resend.Tag]? = nil,
        topicId: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Resend.Failure) -> Resend.SendEmailResponse {
        try await self.contract.emails.create(
            ResendContracts.API.Emails.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            ResendContracts.API.Emails.Request.Create(
                from: from,
                to: to,
                subject: subject,
                bcc: bcc,
                cc: cc,
                replyTo: replyTo,
                html: html,
                text: text,
                template: template,
                headers: headers,
                scheduledAt: scheduledAt,
                attachments: attachments,
                tags: tags,
                topicId: topicId
            )
        )
    }
}
