public import Resend_Types

extension Resend.Path {
    public struct Domain: Sendable {
        package let contract: ResendContracts.API
        package let domainId: String
    }
}

extension Resend.Path {
    public func domain(_ domainId: String) -> Resend.Path.Domain { .init(contract: contract, domainId: domainId) }
}

extension Resend.Path.Domain {
    public func get() async throws(Resend.Failure) -> Resend.Domain { try await self.contract.domains.get(domainId: self.domainId) }

    public func update(
        openTracking: Bool? = nil,
        clickTracking: Bool? = nil,
        tls: ResendContracts.API.Domains.Request.Update.Tls? = nil,
        capabilities: Resend.DomainCapabilities? = nil,
        trackingSubdomain: String? = nil
    ) async throws(Resend.Failure) -> Resend.UpdateDomainResponseSuccess {
        try await self.contract.domains.update(
            domainId: self.domainId,
            ResendContracts.API.Domains.Request.Update(openTracking: openTracking, clickTracking: clickTracking, tls: tls, capabilities: capabilities, trackingSubdomain: trackingSubdomain)
        )
    }

    public func delete() async throws(Resend.Failure) -> Resend.DeleteDomainResponse { try await self.contract.domains.delete(domainId: self.domainId) }

    public func verify(scope: [String]? = nil) async throws(Resend.Failure) -> Resend.VerifyDomainResponse {
        try await self.contract.domains.verify(domainId: self.domainId, ResendContracts.API.Domains.Request.Verify(scope: scope))
    }

    public func forge(customReturnPath: String? = nil) async throws(Resend.Failure) -> Resend.Domain {
        try await self.contract.domains.forge(domainId: self.domainId, ResendContracts.API.Domains.Request.Forge(customReturnPath: customReturnPath))
    }
}
