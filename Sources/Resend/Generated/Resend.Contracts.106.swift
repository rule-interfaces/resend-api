public import Resend_Types

extension Resend.Path.Domain.Claim {
    public struct Verify: Sendable {
        package let contract: ResendContracts.API
        package let domainId: String
    }
}

extension Resend.Path.Domain.Claim {
    public var verify: Resend.Path.Domain.Claim.Verify { .init(contract: contract, domainId: domainId) }
}

extension Resend.Path.Domain.Claim.Verify {
    public func create() async throws(Resend.Failure) -> Resend.DomainClaim { try await self.contract.domains.claim.verify.create(domainId: self.domainId) }
}
