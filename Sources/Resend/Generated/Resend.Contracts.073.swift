public import Resend_Types

extension Resend.Path.Audiences {
    public struct Item: Sendable {
        package let contract: ResendContracts.API
        package let id: String
    }
}

extension Resend.Path.Audiences {
    public func callAsFunction(_ id: String) -> Resend.Path.Audiences.Item { .init(contract: contract, id: id) }
}

extension Resend.Path.Audiences.Item {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Resend.Failure) -> Resend.GetAudienceResponseSuccess { try await self.contract.audiences.get(id: self.id) }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete() async throws(Resend.Failure) -> Resend.RemoveAudienceResponseSuccess { try await self.contract.audiences.delete(id: self.id) }
}
