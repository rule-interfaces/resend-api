public import Resend_Types

extension Resend.Path.SecurityChecks {
    public struct Recheck: Sendable {
        package let contract: ResendContracts.API
    }
}

extension Resend.Path.SecurityChecks {
    public var recheck: Resend.Path.SecurityChecks.Recheck { .init(contract: contract) }
}

extension Resend.Path.SecurityChecks.Recheck {
    public func create() async throws(Resend.Failure) -> Resend.RecheckSecurityChecksResponse { try await self.contract.securityChecks.recheck.create() }
}
