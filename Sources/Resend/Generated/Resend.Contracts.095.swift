public import Resend_Types

extension Resend.Path.Suppressions {
    public struct Batch: Sendable {
        package let contract: ResendContracts.API
    }
}

extension Resend.Path.Suppressions {
    public var batch: Resend.Path.Suppressions.Batch { .init(contract: contract) }
}
