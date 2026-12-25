extension Resend.Path {
    public struct ApiKey: Sendable {
        let contract: Resend.API
        let apiKeyId: String
        public func update(name: String) async throws(Resend.Failure) -> Resend.UpdateApiKeyResponse {
            try await self.contract.apiKeys.update(apiKeyId: self.apiKeyId, Resend.API.ApiKeys.Request.Update(name: name))
        }
        public func delete() async throws(Resend.Failure) -> Resend.DeleteApiKeyResponse { try await self.contract.apiKeys.delete(apiKeyId: self.apiKeyId) }
    }
}
