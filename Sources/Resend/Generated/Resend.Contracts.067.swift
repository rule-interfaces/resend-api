public import Resend_Types

extension Resend.Path.Oauth {
    public struct OauthGrant: Sendable {
        package let contract: ResendContracts.API
        package let oauthGrantId: String
    }
}

extension Resend.Path.Oauth {
    public func oauthGrant(_ oauthGrantId: String) -> Resend.Path.Oauth.OauthGrant { .init(contract: contract, oauthGrantId: oauthGrantId) }
}

extension Resend.Path.Oauth.OauthGrant {
    public func delete() async throws(Resend.Failure) -> Resend.RevokeOAuthGrantResponse { try await self.contract.oauth.grants.delete(oauthGrantId: self.oauthGrantId) }
}
