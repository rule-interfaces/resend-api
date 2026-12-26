public import Resend_Types

extension Resend.Path.Oauth {
    public struct Grants: Sendable {
        package let contract: ResendContracts.API
    }
}

extension Resend.Path.Oauth {
    public var grants: Resend.Path.Oauth.Grants { .init(contract: contract) }
}

extension Resend.Path.Oauth.Grants {
    public func get(limit: Int64? = nil, after: String? = nil, before: String? = nil) async throws(Resend.Failure) -> Resend.ListOAuthGrantsResponse {
        try await self.contract.oauth.grants.get(ResendContracts.API.Oauth.Grants.Request.GetQuery(limit: limit, after: after, before: before))
    }
}
