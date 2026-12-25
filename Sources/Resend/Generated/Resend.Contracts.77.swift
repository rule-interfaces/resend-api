extension Resend.Path {
    public struct SecurityCheck: Sendable {
        let contract: Resend.API
        let securityCheckId: String
        public var findings: Resend.Path.SecurityCheck.Findings { .init(contract: contract, securityCheckId: securityCheckId) }
        public func get() async throws(Resend.Failure) -> Resend.SecurityCheck { try await self.contract.securityChecks.get(securityCheckId: self.securityCheckId) }

        public struct Findings: Sendable {
            let contract: Resend.API
            let securityCheckId: String
            public func list() async throws(Resend.Failure) -> Resend.ListSecurityCheckFindingsResponse { try await self.contract.securityChecks.findings.list(securityCheckId: self.securityCheckId) }
        }
    }
}
