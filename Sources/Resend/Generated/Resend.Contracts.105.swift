public import Resend_Types

extension Resend.Path.Domain {
    public struct Claim: Sendable {
        package let contract: ResendContracts.API
        package let domainId: String
    }
}

extension Resend.Path.Domain {
    public var claim: Resend.Path.Domain.Claim { .init(contract: contract, domainId: domainId) }
}

extension Resend.Path.Domain.Claim {
    public func get() async throws(Resend.Failure) -> Resend.DomainClaim { try await self.contract.domains.claim.get(domainId: self.domainId) }
}
