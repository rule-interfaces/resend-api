extension Resend.Path {
    public struct Domain: Sendable {
        let contract: Resend.API
        let domainId: String
        public var connectLink: Resend.Path.Domain.ConnectLink { .init(contract: contract, domainId: domainId) }
        public var claim: Resend.Path.Domain.Claim { .init(contract: contract, domainId: domainId) }
        public func get() async throws(Resend.Failure) -> Resend.Domain { try await self.contract.domains.get(domainId: self.domainId) }
        public func update(
            openTracking: Bool? = nil,
            clickTracking: Bool? = nil,
            tls: Resend.API.Domains.Request.Update.Tls? = nil,
            capabilities: Resend.DomainCapabilities? = nil,
            trackingSubdomain: String? = nil
        ) async throws(Resend.Failure) -> Resend.UpdateDomainResponseSuccess {
            try await self.contract.domains.update(
                domainId: self.domainId,
                Resend.API.Domains.Request.Update(openTracking: openTracking, clickTracking: clickTracking, tls: tls, capabilities: capabilities, trackingSubdomain: trackingSubdomain)
            )
        }
        public func delete() async throws(Resend.Failure) -> Resend.DeleteDomainResponse { try await self.contract.domains.delete(domainId: self.domainId) }
        public func verify(scope: [String]? = nil) async throws(Resend.Failure) -> Resend.VerifyDomainResponse {
            try await self.contract.domains.verify(domainId: self.domainId, Resend.API.Domains.Request.Verify(scope: scope))
        }
        public func forge(customReturnPath: String? = nil) async throws(Resend.Failure) -> Resend.Domain {
            try await self.contract.domains.forge(domainId: self.domainId, Resend.API.Domains.Request.Forge(customReturnPath: customReturnPath))
        }

        public struct ConnectLink: Sendable {
            let contract: Resend.API
            let domainId: String
            public func get() async throws(Resend.Failure) -> Resend.DomainConnectLinkResponse { try await self.contract.domains.connectLink.get(domainId: self.domainId) }
        }

        public struct Claim: Sendable {
            let contract: Resend.API
            let domainId: String
            public var verify: Resend.Path.Domain.Claim.Verify { .init(contract: contract, domainId: domainId) }
            public func get() async throws(Resend.Failure) -> Resend.DomainClaim { try await self.contract.domains.claim.get(domainId: self.domainId) }

            public struct Verify: Sendable {
                let contract: Resend.API
                let domainId: String
                public func create() async throws(Resend.Failure) -> Resend.DomainClaim { try await self.contract.domains.claim.verify.create(domainId: self.domainId) }
            }
        }
    }
}
