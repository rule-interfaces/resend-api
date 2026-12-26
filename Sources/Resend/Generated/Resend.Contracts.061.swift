public import Coder
public import IETF_RFC_9562
public import Resend_Types

extension Resend.Path.Emails.Email {
    public struct Attachment: Sendable {
        package let contract: ResendContracts.API
        package let emailId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let attachmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Resend.Path.Emails.Email {
    public func attachment(_ attachmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Resend.Path.Emails.Email.Attachment { .init(contract: contract, emailId: emailId, attachmentId: attachmentId) }
}

extension Resend.Path.Emails.Email.Attachment {
    public func get() async throws(Resend.Failure) -> Resend.RetrievedAttachment { try await self.contract.emails.receiving.attachments.get(emailId: self.emailId, attachmentId: self.attachmentId) }
}
