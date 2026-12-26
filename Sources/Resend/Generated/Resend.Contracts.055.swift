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

    public func create(_ headers: ResendContracts.API.Emails.Request.CreateHeaders, _ request: ResendContracts.API.Emails.Request.Create) async throws(Resend.Failure) -> Resend.SendEmailResponse {
        try await self.contract.emails.create(headers, request)
    }
}
