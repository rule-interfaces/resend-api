public import Resend_Types

extension Resend.Path {
    public struct Suppressions: Sendable {
        package let contract: ResendContracts.API
    }
}

extension Resend.Path {
    public var suppressions: Resend.Path.Suppressions { .init(contract: contract) }
}

extension Resend.Path.Suppressions {
    public func get(
        origin: ResendContracts.API.Suppressions.Request.GetQuery.Origin? = nil,
        limit: Int64? = nil,
        after: String? = nil,
        before: String? = nil
    ) async throws(Resend.Failure) -> Resend.ListSuppressionsResponseSuccess {
        try await self.contract.suppressions.get(ResendContracts.API.Suppressions.Request.GetQuery(origin: origin, limit: limit, after: after, before: before))
    }

    public func create(email: String) async throws(Resend.Failure) -> Resend.CreateSuppressionResponseSuccess {
        try await self.contract.suppressions.create(ResendContracts.API.Suppressions.Request.Create(email: email))
    }
}
