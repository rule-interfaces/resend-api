public import Resend_Types

extension Resend.Path.Contact {
    public struct Topics: Sendable {
        package let contract: ResendContracts.API
        package let contactId: String
    }
}

extension Resend.Path.Contact {
    public var topics: Resend.Path.Contact.Topics { .init(contract: contract, contactId: contactId) }
}

extension Resend.Path.Contact.Topics {
    public func get(limit: Int64? = nil, after: String? = nil, before: String? = nil) async throws(Resend.Failure) -> Resend.GetContactTopicsResponseSuccess {
        try await self.contract.contacts.topics.get(contactId: self.contactId, ResendContracts.API.Contacts.Topics.Request.GetQuery(limit: limit, after: after, before: before))
    }

    public func update(_ request: [ResendContracts.API.Contacts.Topics.Request.UpdateBody]) async throws(Resend.Failure) -> Resend.UpdateContactTopicsResponseSuccess {
        try await self.contract.contacts.topics.update(contactId: self.contactId, request)
    }
}
