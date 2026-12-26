public import Resend_Types

extension Resend.Path {
    public struct Email: Sendable {
        package let contract: ResendContracts.API
        package let emailId: String
    }
}

extension Resend.Path {
    public func email(_ emailId: String) -> Resend.Path.Email { .init(contract: contract, emailId: emailId) }
}

extension Resend.Path.Email {
    public func get() async throws(Resend.Failure) -> Resend.Email { try await self.contract.emails.get(emailId: self.emailId) }

    public func update(scheduledAt: String) async throws(Resend.Failure) -> Resend.UpdateEmailResponse {
        try await self.contract.emails.update(emailId: self.emailId, ResendContracts.API.Emails.Request.Update(scheduledAt: scheduledAt))
    }

    public func cancel() async throws(Resend.Failure) -> Resend.UpdateEmailResponse { try await self.contract.emails.cancel(emailId: self.emailId) }

    public func share(expiresIn: String? = nil) async throws(Resend.Failure) -> Resend.ShareEmailResponse {
        try await self.contract.emails.share(emailId: self.emailId, ResendContracts.API.Emails.Request.Share(expiresIn: expiresIn))
    }
}
