public import Resend_Types

extension Resend.Path.Contact {
    public struct Segment: Sendable {
        package let contract: ResendContracts.API
        package let contactId: String
        package let segmentId: String
    }
}

extension Resend.Path.Contact {
    public func segment(_ segmentId: String) -> Resend.Path.Contact.Segment { .init(contract: contract, contactId: contactId, segmentId: segmentId) }
}

extension Resend.Path.Contact.Segment {
    public func update() async throws(Resend.Failure) -> Resend.AddContactToSegmentResponseSuccess {
        try await self.contract.contacts.segments.update(contactId: self.contactId, segmentId: self.segmentId)
    }

    public func delete() async throws(Resend.Failure) -> Resend.RemoveContactFromSegmentResponseSuccess {
        try await self.contract.contacts.segments.delete(contactId: self.contactId, segmentId: self.segmentId)
    }
}
