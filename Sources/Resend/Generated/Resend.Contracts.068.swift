public import Resend_Types

extension Resend.Path {
    public struct SecurityChecks: Sendable {
        package let contract: ResendContracts.API
    }
}

extension Resend.Path {
    public var securityChecks: Resend.Path.SecurityChecks { .init(contract: contract) }
}

extension Resend.Path.SecurityChecks {
    public func list() async throws(Resend.Failure) -> Resend.ListSecurityChecksResponse { try await self.contract.securityChecks.list() }
}
