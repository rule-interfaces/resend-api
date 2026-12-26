public import Resend_Types

extension Resend.Path {
    public struct SecurityCheck: Sendable {
        package let contract: ResendContracts.API
        package let securityCheckId: String
    }
}

extension Resend.Path {
    public func securityCheck(_ securityCheckId: String) -> Resend.Path.SecurityCheck { .init(contract: contract, securityCheckId: securityCheckId) }
}

extension Resend.Path.SecurityCheck {
    public func get() async throws(Resend.Failure) -> Resend.SecurityCheck { try await self.contract.securityChecks.get(securityCheckId: self.securityCheckId) }
}
