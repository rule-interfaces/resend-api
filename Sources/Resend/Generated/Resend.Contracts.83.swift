extension Resend.Path {
    public struct Suppression: Sendable {
        let contract: Resend.API
        let suppression: String
        public func get() async throws(Resend.Failure) -> Resend.GetSuppressionResponseSuccess { try await self.contract.suppressions.get(suppression: self.suppression) }
        public func delete() async throws(Resend.Failure) -> Resend.RemoveSuppressionResponseSuccess { try await self.contract.suppressions.delete(suppression: self.suppression) }
    }
}
