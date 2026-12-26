public import Resend_Types

extension Resend.Path {
    public struct ApiKeys: Sendable {
        package let contract: ResendContracts.API
    }
}

extension Resend.Path {
    public var apiKeys: Resend.Path.ApiKeys { .init(contract: contract) }
}

extension Resend.Path.ApiKeys {
    public func get(limit: Int64? = nil, after: String? = nil, before: String? = nil) async throws(Resend.Failure) -> Resend.ListApiKeysResponse {
        try await self.contract.apiKeys.get(ResendContracts.API.ApiKeys.Request.GetQuery(limit: limit, after: after, before: before))
    }

    public func create(name: String, permission: ResendContracts.API.ApiKeys.Request.Create.Permission? = nil, domainId: String? = nil) async throws(Resend.Failure) -> Resend.CreateApiKeyResponse {
        try await self.contract.apiKeys.create(ResendContracts.API.ApiKeys.Request.Create(name: name, permission: permission, domainId: domainId))
    }
}
