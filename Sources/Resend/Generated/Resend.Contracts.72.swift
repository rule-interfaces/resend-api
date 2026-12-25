extension Resend.Path {
    public struct Usage: Sendable {
        let contract: Resend.API
        public func get() async throws(Resend.Failure) -> Resend.GetUsageResponseSuccess { try await self.contract.usage.get() }
    }
}
