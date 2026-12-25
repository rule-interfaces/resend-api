extension Resend.Path {
    public struct ApiKeys: Sendable {
        let contract: Resend.API
        public func get(limit: Int64? = nil, after: String? = nil, before: String? = nil) async throws(Resend.Failure) -> Resend.ListApiKeysResponse {
            try await self.contract.apiKeys.get(Resend.API.ApiKeys.Request.GetQuery(limit: limit, after: after, before: before))
        }
        public func create(name: String, permission: Resend.API.ApiKeys.Request.Create.Permission? = nil, domainId: String? = nil) async throws(Resend.Failure) -> Resend.CreateApiKeyResponse {
            try await self.contract.apiKeys.create(Resend.API.ApiKeys.Request.Create(name: name, permission: permission, domainId: domainId))
        }
    }
}
