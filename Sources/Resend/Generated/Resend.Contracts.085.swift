public import Resend_Types

extension Resend.Path.Segments.Item {
    public struct Contacts: Sendable {
        package let contract: ResendContracts.API
        package let id: String
    }
}

extension Resend.Path.Segments.Item {
    public var contacts: Resend.Path.Segments.Item.Contacts { .init(contract: contract, id: id) }
}

extension Resend.Path.Segments.Item.Contacts {
    public func get(limit: Int64? = nil, after: String? = nil, before: String? = nil) async throws(Resend.Failure) -> Resend.ListContactsResponseSuccess {
        try await self.contract.segments.contacts.get(id: self.id, ResendContracts.API.Segments.Contacts.Request.GetQuery(limit: limit, after: after, before: before))
    }
}
