public import Resend_Types

extension Resend.Path {
    public struct ApiKey: Sendable {
        package let contract: ResendContracts.API
        package let apiKeyId: String
    }
}

extension Resend.Path {
    public func apiKey(_ apiKeyId: String) -> Resend.Path.ApiKey { .init(contract: contract, apiKeyId: apiKeyId) }
}

extension Resend.Path.ApiKey {
    public func update(name: String) async throws(Resend.Failure) -> Resend.UpdateApiKeyResponse {
        try await self.contract.apiKeys.update(apiKeyId: self.apiKeyId, ResendContracts.API.ApiKeys.Request.Update(name: name))
    }

    public func delete() async throws(Resend.Failure) -> Resend.DeleteApiKeyResponse { try await self.contract.apiKeys.delete(apiKeyId: self.apiKeyId) }
}
