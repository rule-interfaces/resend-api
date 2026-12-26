public import Resend_Types

extension Resend.Path.Emails {
    public struct Batch: Sendable {
        package let contract: ResendContracts.API
    }
}

extension Resend.Path.Emails {
    public var batch: Resend.Path.Emails.Batch { .init(contract: contract) }
}

extension Resend.Path.Emails.Batch {
    public func create(_ headers: ResendContracts.API.Emails.Batch.Request.CreateHeaders, _ request: [Resend.SendEmailRequest]) async throws(Resend.Failure) -> Resend.CreateBatchEmailsResponse {
        try await self.contract.emails.batch.create(headers, request)
    }
}
