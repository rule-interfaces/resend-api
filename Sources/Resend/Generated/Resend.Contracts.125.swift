public import Resend_Types

extension Resend.Path {
    public struct Suppression: Sendable {
        package let contract: ResendContracts.API
        package let suppression: String
    }
}

extension Resend.Path {
    public func suppression(_ suppression: String) -> Resend.Path.Suppression { .init(contract: contract, suppression: suppression) }
}

extension Resend.Path.Suppression {
    public func get() async throws(Resend.Failure) -> Resend.GetSuppressionResponseSuccess { try await self.contract.suppressions.get(suppression: self.suppression) }

    public func delete() async throws(Resend.Failure) -> Resend.RemoveSuppressionResponseSuccess { try await self.contract.suppressions.delete(suppression: self.suppression) }
}
