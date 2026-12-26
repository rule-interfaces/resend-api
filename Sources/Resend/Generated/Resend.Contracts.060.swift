public import Coder
public import IETF_RFC_9562
public import Resend_Types

extension Resend.Path.Emails.Email {
    public struct Attachments: Sendable {
        package let contract: ResendContracts.API
        package let emailId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Resend.Path.Emails.Email {
    public var attachments: Resend.Path.Emails.Email.Attachments { .init(contract: contract, emailId: emailId) }
}

extension Resend.Path.Emails.Email.Attachments {
    public func get(
        limit: Int64? = nil,
        after: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        before: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Resend.Failure) -> Resend.ListAttachmentsResponse {
        try await self.contract.emails.receiving.attachments.get(
            emailId: self.emailId,
            ResendContracts.API.Emails.Receiving.Attachments.Request.GetEmailIdQuery(limit: limit, after: after, before: before)
        )
    }
}
