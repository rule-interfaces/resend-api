public import Resend_Types

extension Resend.Path.Contact {
    public struct Segments: Sendable {
        package let contract: ResendContracts.API
        package let contactId: String
    }
}

extension Resend.Path.Contact {
    public var segments: Resend.Path.Contact.Segments { .init(contract: contract, contactId: contactId) }
}

extension Resend.Path.Contact.Segments {
    public func get(limit: Int64? = nil, after: String? = nil, before: String? = nil) async throws(Resend.Failure) -> Resend.ListContactSegmentsResponseSuccess {
        try await self.contract.contacts.segments.get(contactId: self.contactId, ResendContracts.API.Contacts.Segments.Request.GetQuery(limit: limit, after: after, before: before))
    }
}
