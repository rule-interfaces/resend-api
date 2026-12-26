public import Resend_Types

extension Resend.Path {
    public struct Domains: Sendable {
        package let contract: ResendContracts.API
    }
}

extension Resend.Path {
    public var domains: Resend.Path.Domains { .init(contract: contract) }
}

extension Resend.Path.Domains {
    public func get(limit: Int64? = nil, after: String? = nil, before: String? = nil) async throws(Resend.Failure) -> Resend.ListDomainsResponse {
        try await self.contract.domains.get(ResendContracts.API.Domains.Request.GetQuery(limit: limit, after: after, before: before))
    }

    public func create(
        name: String,
        region: ResendContracts.API.Domains.Request.Create.Region? = nil,
        customReturnPath: String? = nil,
        openTracking: Bool? = nil,
        clickTracking: Bool? = nil,
        tls: ResendContracts.API.Domains.Request.Create.Tls? = nil,
        capabilities: Resend.DomainCapabilities? = nil,
        trackingSubdomain: String? = nil
    ) async throws(Resend.Failure) -> Resend.CreateDomainResponse {
        try await self.contract.domains.create(
            ResendContracts.API.Domains.Request.Create(
                name: name,
                region: region,
                customReturnPath: customReturnPath,
                openTracking: openTracking,
                clickTracking: clickTracking,
                tls: tls,
                capabilities: capabilities,
                trackingSubdomain: trackingSubdomain
            )
        )
    }
}
