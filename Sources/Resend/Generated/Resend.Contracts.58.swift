extension Resend.Path {
    public struct Oauth: Sendable {
        let contract: Resend.API
        public var grants: Resend.Path.Oauth.Grants { .init(contract: contract) }
        public func oauthGrant(_ oauthGrantId: String) -> Resend.Path.Oauth.OauthGrant { .init(contract: contract, oauthGrantId: oauthGrantId) }

        public struct Grants: Sendable {
            let contract: Resend.API
            public func get(limit: Int64? = nil, after: String? = nil, before: String? = nil) async throws(Resend.Failure) -> Resend.ListOAuthGrantsResponse {
                try await self.contract.oauth.grants.get(Resend.API.Oauth.Grants.Request.GetQuery(limit: limit, after: after, before: before))
            }
        }

        public struct OauthGrant: Sendable {
            let contract: Resend.API
            let oauthGrantId: String
            public func delete() async throws(Resend.Failure) -> Resend.RevokeOAuthGrantResponse { try await self.contract.oauth.grants.delete(oauthGrantId: self.oauthGrantId) }
        }
    }
}
