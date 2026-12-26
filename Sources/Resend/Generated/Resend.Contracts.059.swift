public import Coder
public import IETF_RFC_9562
public import Resend_Types

extension Resend.Path.Emails {
    public struct Email: Sendable {
        package let contract: ResendContracts.API
        package let emailId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Resend.Path.Emails {
    public func email(_ emailId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Resend.Path.Emails.Email { .init(contract: contract, emailId: emailId) }
}

extension Resend.Path.Emails.Email {
    public func get(htmlFormat: ResendContracts.API.Emails.Receiving.Request.GetEmailIdQuery.HtmlFormat? = nil) async throws(Resend.Failure) -> Resend.GetReceivedEmailResponse {
        try await self.contract.emails.receiving.get(emailId: self.emailId, ResendContracts.API.Emails.Receiving.Request.GetEmailIdQuery(htmlFormat: htmlFormat))
    }
}
