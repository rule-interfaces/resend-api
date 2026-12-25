extension Resend.Path {
    public struct ContactProperties: Sendable {
        let contract: Resend.API
        public func callAsFunction(_ id: String) -> Resend.Path.ContactProperties.Item { .init(contract: contract, id: id) }
        public func get(limit: Int64? = nil, after: String? = nil, before: String? = nil) async throws(Resend.Failure) -> Resend.ListContactPropertiesResponseSuccess {
            try await self.contract.contactProperties.get(Resend.API.ContactProperties.Request.GetQueryQuery(limit: limit, after: after, before: before))
        }
        public func create(
            key: String,
            type: Resend.API.ContactProperties.Request.Create.TypeValue,
            fallbackValue: Resend.API.ContactProperties.Request.Create.FallbackValue? = nil
        ) async throws(Resend.Failure) -> Resend.CreateContactPropertyResponseSuccess {
            try await self.contract.contactProperties.create(Resend.API.ContactProperties.Request.Create(key: key, type: type, fallbackValue: fallbackValue))
        }

        public struct Item: Sendable {
            let contract: Resend.API
            let id: String
            public func get() async throws(Resend.Failure) -> Resend.GetContactPropertyResponseSuccess { try await self.contract.contactProperties.get(id: self.id) }
            public func update(fallbackValue: Resend.API.ContactProperties.Request.Update.FallbackValue? = nil) async throws(Resend.Failure) -> Resend.UpdateContactPropertyResponseSuccess {
                try await self.contract.contactProperties.update(id: self.id, Resend.API.ContactProperties.Request.Update(fallbackValue: fallbackValue))
            }
            public func delete() async throws(Resend.Failure) -> Resend.RemoveContactPropertyResponseSuccess { try await self.contract.contactProperties.delete(id: self.id) }
        }
    }
}
