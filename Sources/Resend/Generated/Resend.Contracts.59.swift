extension Resend.Path {
    public struct SecurityChecks: Sendable {
        let contract: Resend.API
        public var recheck: Resend.Path.SecurityChecks.Recheck { .init(contract: contract) }
        public func list() async throws(Resend.Failure) -> Resend.ListSecurityChecksResponse { try await self.contract.securityChecks.list() }

        public struct Recheck: Sendable {
            let contract: Resend.API
            public func create() async throws(Resend.Failure) -> Resend.RecheckSecurityChecksResponse { try await self.contract.securityChecks.recheck.create() }
        }
    }
}
