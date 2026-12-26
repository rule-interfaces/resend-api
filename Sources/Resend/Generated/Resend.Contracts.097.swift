public import Resend_Types

extension Resend.Path.Suppressions.Batch {
    public struct Remove: Sendable {
        package let contract: ResendContracts.API
    }
}

extension Resend.Path.Suppressions.Batch {
    public var remove: Resend.Path.Suppressions.Batch.Remove { .init(contract: contract) }
}

extension Resend.Path.Suppressions.Batch.Remove {
    public func create(emails: [String]? = nil, ids: [String]? = nil) async throws(Resend.Failure) -> Resend.BatchRemoveSuppressionsResponseSuccess {
        try await self.contract.suppressions.batch.remove.create(ResendContracts.API.Suppressions.Batch.Remove.Request.Create(emails: emails, ids: ids))
    }
}
