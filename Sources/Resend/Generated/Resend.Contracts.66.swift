extension Resend.Path {
    public struct Topics: Sendable {
        let contract: Resend.API
        public func callAsFunction(_ id: String) -> Resend.Path.Topics.Item { .init(contract: contract, id: id) }
        public func get(limit: Int64? = nil, after: String? = nil, before: String? = nil) async throws(Resend.Failure) -> Resend.ListTopicsResponseSuccess {
            try await self.contract.topics.get(Resend.API.Topics.Request.GetQueryQuery(limit: limit, after: after, before: before))
        }
        public func create(
            name: String,
            defaultSubscription: Resend.API.Topics.Request.Create.DefaultSubscription,
            description: String? = nil,
            visibility: Resend.API.Topics.Request.Create.Visibility? = nil
        ) async throws(Resend.Failure) -> Resend.CreateTopicResponseSuccess {
            try await self.contract.topics.create(Resend.API.Topics.Request.Create(name: name, defaultSubscription: defaultSubscription, description: description, visibility: visibility))
        }

        public struct Item: Sendable {
            let contract: Resend.API
            let id: String
            public func get() async throws(Resend.Failure) -> Resend.GetTopicResponseSuccess { try await self.contract.topics.get(id: self.id) }
            public func update(
                name: String? = nil,
                description: String? = nil,
                visibility: Resend.API.Topics.Request.Update.Visibility? = nil
            ) async throws(Resend.Failure) -> Resend.UpdateTopicResponseSuccess {
                try await self.contract.topics.update(id: self.id, Resend.API.Topics.Request.Update(name: name, description: description, visibility: visibility))
            }
            public func delete() async throws(Resend.Failure) -> Resend.RemoveTopicResponseSuccess { try await self.contract.topics.delete(id: self.id) }
        }
    }
}
