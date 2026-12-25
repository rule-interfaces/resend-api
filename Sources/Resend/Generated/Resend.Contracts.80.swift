extension Resend.Path {
    public struct Log: Sendable {
        let contract: Resend.API
        let logId: String
        public func get() async throws(Resend.Failure) -> Resend.Log { try await self.contract.logs.get(logId: self.logId) }
    }
}
