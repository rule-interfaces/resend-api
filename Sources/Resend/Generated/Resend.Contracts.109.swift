public import Resend_Types

extension Resend.Path.SecurityCheck {
    public struct Findings: Sendable {
        package let contract: ResendContracts.API
        package let securityCheckId: String
    }
}

extension Resend.Path.SecurityCheck {
    public var findings: Resend.Path.SecurityCheck.Findings { .init(contract: contract, securityCheckId: securityCheckId) }
}

extension Resend.Path.SecurityCheck.Findings {
    public func list() async throws(Resend.Failure) -> Resend.ListSecurityCheckFindingsResponse { try await self.contract.securityChecks.findings.list(securityCheckId: self.securityCheckId) }
}
