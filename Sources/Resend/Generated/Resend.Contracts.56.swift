extension Resend.Path {
    public struct Domains: Sendable {
        let contract: Resend.API
        public var claim: Resend.Path.Domains.Claim { .init(contract: contract) }
        public func get(limit: Int64? = nil, after: String? = nil, before: String? = nil) async throws(Resend.Failure) -> Resend.ListDomainsResponse {
            try await self.contract.domains.get(Resend.API.Domains.Request.GetQueryQuery(limit: limit, after: after, before: before))
        }
        public func create(
            name: String,
            region: Resend.API.Domains.Request.Create.Region? = nil,
            customReturnPath: String? = nil,
            openTracking: Bool? = nil,
            clickTracking: Bool? = nil,
            tls: Resend.API.Domains.Request.Create.Tls? = nil,
            capabilities: Resend.DomainCapabilities? = nil,
            trackingSubdomain: String? = nil
        ) async throws(Resend.Failure) -> Resend.CreateDomainResponse {
            try await self.contract.domains.create(
                Resend.API.Domains.Request.Create(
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

        public struct Claim: Sendable {
            let contract: Resend.API
            public func create(
                name: String,
                region: Resend.API.Domains.Claim.Request.Create.Region? = nil,
                customReturnPath: String? = nil,
                openTracking: Bool? = nil,
                clickTracking: Bool? = nil,
                trackingSubdomain: String? = nil
            ) async throws(Resend.Failure) -> Resend.DomainClaim {
                try await self.contract.domains.claim.create(
                    Resend.API.Domains.Claim.Request.Create(
                        name: name,
                        region: region,
                        customReturnPath: customReturnPath,
                        openTracking: openTracking,
                        clickTracking: clickTracking,
                        trackingSubdomain: trackingSubdomain
                    )
                )
            }
        }
    }
}
