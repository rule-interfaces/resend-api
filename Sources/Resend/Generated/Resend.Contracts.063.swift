public import HTTP
public import HTTP_Router_Reply
public import Resend_Types

extension Resend.Path.Domains {
    public struct Claim: Sendable {
        package let contract: ResendContracts.API
    }
}

extension Resend.Path.Domains {
    public var claim: Resend.Path.Domains.Claim { .init(contract: contract) }
}

extension Resend.Path.Domains.Claim {
    public func create(
        name: String,
        region: ResendContracts.API.Domains.Claim.Request.Create.Region? = nil,
        customReturnPath: String? = nil,
        openTracking: Bool? = nil,
        clickTracking: Bool? = nil,
        trackingSubdomain: String? = nil
    ) async throws(Resend.Failure) -> Resend.DomainClaim {
        try await self.contract.domains.claim.create(
            ResendContracts.API.Domains.Claim.Request.Create(
                name: name,
                region: region,
                customReturnPath: customReturnPath,
                openTracking: openTracking,
                clickTracking: clickTracking,
                trackingSubdomain: trackingSubdomain
            )
        ).body
    }

    public func createReply(
        name: String,
        region: ResendContracts.API.Domains.Claim.Request.Create.Region? = nil,
        customReturnPath: String? = nil,
        openTracking: Bool? = nil,
        clickTracking: Bool? = nil,
        trackingSubdomain: String? = nil
    ) async throws(Resend.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Resend.DomainClaim> {
        try await self.contract.domains.claim.create(
            ResendContracts.API.Domains.Claim.Request.Create(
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
