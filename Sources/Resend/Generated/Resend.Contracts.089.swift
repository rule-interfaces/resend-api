public import Resend_Types

extension Resend.Path.ContactProperties {
    public struct Item: Sendable {
        package let contract: ResendContracts.API
        package let id: String
    }
}

extension Resend.Path.ContactProperties {
    public func callAsFunction(_ id: String) -> Resend.Path.ContactProperties.Item { .init(contract: contract, id: id) }
}

extension Resend.Path.ContactProperties.Item {
    public func get() async throws(Resend.Failure) -> Resend.GetContactPropertyResponseSuccess { try await self.contract.contactProperties.get(id: self.id) }

    public func update(fallbackValue: ResendContracts.API.ContactProperties.Request.Update.FallbackValue? = nil) async throws(Resend.Failure) -> Resend.UpdateContactPropertyResponseSuccess {
        try await self.contract.contactProperties.update(id: self.id, ResendContracts.API.ContactProperties.Request.Update(fallbackValue: fallbackValue))
    }

    public func delete() async throws(Resend.Failure) -> Resend.RemoveContactPropertyResponseSuccess { try await self.contract.contactProperties.delete(id: self.id) }
}
