extension Resend.Path {
    public struct Audiences: Sendable {
        let contract: Resend.API
        public func callAsFunction(_ id: String) -> Resend.Path.Audiences.Item { .init(contract: contract, id: id) }
        public func get() async throws(Resend.Failure) -> Resend.ListAudiencesResponseSuccess { try await self.contract.audiences.get() }
        public func create(name: String) async throws(Resend.Failure) -> Resend.CreateAudienceResponseSuccess {
            try await self.contract.audiences.create(Resend.API.Audiences.Request.Create(name: name))
        }

        public struct Item: Sendable {
            let contract: Resend.API
            let id: String
            public func get() async throws(Resend.Failure) -> Resend.GetAudienceResponseSuccess { try await self.contract.audiences.get(id: self.id) }
            public func delete() async throws(Resend.Failure) -> Resend.RemoveAudienceResponseSuccess { try await self.contract.audiences.delete(id: self.id) }
        }
    }
}
