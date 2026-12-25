extension Resend.Path {
    public struct Email: Sendable {
        let contract: Resend.API
        let emailId: String
        public var attachments: Resend.Path.Email.Attachments { .init(contract: contract, emailId: emailId) }
        public func attachment(_ attachmentId: String) -> Resend.Path.Email.Attachment { .init(contract: contract, emailId: emailId, attachmentId: attachmentId) }
        public func get() async throws(Resend.Failure) -> Resend.Email { try await self.contract.emails.get(emailId: self.emailId) }
        public func update(scheduledAt: String) async throws(Resend.Failure) -> Resend.UpdateEmailResponse {
            try await self.contract.emails.update(emailId: self.emailId, Resend.API.Emails.Request.Update(scheduledAt: scheduledAt))
        }
        public func cancel() async throws(Resend.Failure) -> Resend.UpdateEmailResponse { try await self.contract.emails.cancel(emailId: self.emailId) }
        public func share(expiresIn: String? = nil) async throws(Resend.Failure) -> Resend.ShareEmailResponse {
            try await self.contract.emails.share(emailId: self.emailId, Resend.API.Emails.Request.Share(expiresIn: expiresIn))
        }

        public struct Attachments: Sendable {
            let contract: Resend.API
            let emailId: String
            public func get(limit: Int64? = nil, after: String? = nil, before: String? = nil) async throws(Resend.Failure) -> Resend.ListAttachmentsResponse {
                try await self.contract.emails.attachments.get(emailId: self.emailId, Resend.API.Emails.Attachments.Request.GetEmailIdQueryQuery(limit: limit, after: after, before: before))
            }
        }

        public struct Attachment: Sendable {
            let contract: Resend.API
            let emailId: String
            let attachmentId: String
            public func get() async throws(Resend.Failure) -> Resend.RetrievedAttachment { try await self.contract.emails.attachments.get(emailId: self.emailId, attachmentId: self.attachmentId) }
        }
    }
}
