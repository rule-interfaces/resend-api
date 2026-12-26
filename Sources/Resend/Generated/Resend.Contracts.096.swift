public import Resend_Types

extension Resend.Path.Suppressions.Batch {
    public struct Add: Sendable {
        package let contract: ResendContracts.API
    }
}

extension Resend.Path.Suppressions.Batch {
    public var add: Resend.Path.Suppressions.Batch.Add { .init(contract: contract) }
}

extension Resend.Path.Suppressions.Batch.Add {
    public func create(emails: [String]) async throws(Resend.Failure) -> Resend.BatchAddSuppressionsResponseSuccess {
        try await self.contract.suppressions.batch.add.create(ResendContracts.API.Suppressions.Batch.Add.Request.Create(emails: emails))
    }
}
