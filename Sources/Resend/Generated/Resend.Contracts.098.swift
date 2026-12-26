public import Resend_Types

extension Resend.Path {
    public struct Usage: Sendable {
        package let contract: ResendContracts.API
    }
}

extension Resend.Path {
    public var usage: Resend.Path.Usage { .init(contract: contract) }
}

extension Resend.Path.Usage {
    public func get() async throws(Resend.Failure) -> Resend.GetUsageResponseSuccess { try await self.contract.usage.get() }
}
