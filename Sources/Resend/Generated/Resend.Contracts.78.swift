extension Resend.Path {
    public struct Contact: Sendable {
        let contract: Resend.API
        let contactId: String
        public var segments: Resend.Path.Contact.Segments { .init(contract: contract, contactId: contactId) }
        public var topics: Resend.Path.Contact.Topics { .init(contract: contract, contactId: contactId) }
        public func segment(_ segmentId: String) -> Resend.Path.Contact.Segment { .init(contract: contract, contactId: contactId, segmentId: segmentId) }

        public struct Segments: Sendable {
            let contract: Resend.API
            let contactId: String
            public func get(limit: Int64? = nil, after: String? = nil, before: String? = nil) async throws(Resend.Failure) -> Resend.ListContactSegmentsResponseSuccess {
                try await self.contract.contacts.segments.get(contactId: self.contactId, Resend.API.Contacts.Segments.Request.GetQuery(limit: limit, after: after, before: before))
            }
        }

        public struct Topics: Sendable {
            let contract: Resend.API
            let contactId: String
            public func get(limit: Int64? = nil, after: String? = nil, before: String? = nil) async throws(Resend.Failure) -> Resend.GetContactTopicsResponseSuccess {
                try await self.contract.contacts.topics.get(contactId: self.contactId, Resend.API.Contacts.Topics.Request.GetQuery(limit: limit, after: after, before: before))
            }
            public func update(_ request: [Resend.API.Contacts.Topics.Request.UpdateBody]) async throws(Resend.Failure) -> Resend.UpdateContactTopicsResponseSuccess {
                try await self.contract.contacts.topics.update(contactId: self.contactId, request)
            }
        }

        public struct Segment: Sendable {
            let contract: Resend.API
            let contactId: String
            let segmentId: String
            public func update() async throws(Resend.Failure) -> Resend.AddContactToSegmentResponseSuccess {
                try await self.contract.contacts.segments.update(contactId: self.contactId, segmentId: self.segmentId)
            }
            public func delete() async throws(Resend.Failure) -> Resend.RemoveContactFromSegmentResponseSuccess {
                try await self.contract.contacts.segments.delete(contactId: self.contactId, segmentId: self.segmentId)
            }
        }
    }
}
