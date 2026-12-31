public import Resend_Types

extension Resend.Path.Contacts {
    public struct Item: Sendable {
        package let contract: ResendContracts.API
        package let id: String
    }
}

extension Resend.Path.Contacts {
    public func callAsFunction(_ id: String) -> Resend.Path.Contacts.Item { .init(contract: contract, id: id) }
}

extension Resend.Path.Contacts.Item {
    public func get() async throws(Resend.Failure) -> Resend.GetContactResponseSuccess { try await self.contract.contacts.get(id: self.id) }

    public func update(
        email: String? = nil,
        firstName: String? = nil,
        lastName: String? = nil,
        unsubscribed: Bool? = nil,
        properties: [String: ResendContracts.API.Contacts.Request.Update.Properties?]? = nil
    ) async throws(Resend.Failure) -> Resend.UpdateContactResponseSuccess {
        try await self.contract.contacts.update(
            id: self.id,
            ResendContracts.API.Contacts.Request.Update(email: email, firstName: firstName, lastName: lastName, unsubscribed: unsubscribed, properties: properties)
        )
    }

    public func delete() async throws(Resend.Failure) -> Resend.RemoveContactResponseSuccess { try await self.contract.contacts.delete(id: self.id) }
}
