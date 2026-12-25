public import JSON

extension Resend.Path {
    public struct Segments: Sendable {
        let contract: Resend.API
        public func callAsFunction(_ id: String) -> Resend.Path.Segments.Item { .init(contract: contract, id: id) }
        public func get(limit: Int64? = nil, after: String? = nil, before: String? = nil) async throws(Resend.Failure) -> Resend.ListSegmentsResponseSuccess {
            try await self.contract.segments.get(Resend.API.Segments.Request.GetQueryQuery(limit: limit, after: after, before: before))
        }
        public func create(name: String, audienceId: String? = nil, filter: JSON? = nil) async throws(Resend.Failure) -> Resend.CreateSegmentResponseSuccess {
            try await self.contract.segments.create(Resend.API.Segments.Request.Create(name: name, audienceId: audienceId, filter: filter))
        }

        public struct Item: Sendable {
            let contract: Resend.API
            let id: String
            public var contacts: Resend.Path.Segments.Item.Contacts { .init(contract: contract, id: id) }
            public func get() async throws(Resend.Failure) -> Resend.GetSegmentResponseSuccess { try await self.contract.segments.get(id: self.id) }
            public func update(name: String) async throws(Resend.Failure) -> Resend.UpdateSegmentResponseSuccess {
                try await self.contract.segments.update(id: self.id, Resend.API.Segments.Request.Update(name: name))
            }
            public func delete() async throws(Resend.Failure) -> Resend.RemoveSegmentResponseSuccess { try await self.contract.segments.delete(id: self.id) }

            public struct Contacts: Sendable {
                let contract: Resend.API
                let id: String
                public func get(limit: Int64? = nil, after: String? = nil, before: String? = nil) async throws(Resend.Failure) -> Resend.ListContactsResponseSuccess {
                    try await self.contract.segments.contacts.get(id: self.id, Resend.API.Segments.Contacts.Request.GetQuery(limit: limit, after: after, before: before))
                }
            }
        }
    }
}
