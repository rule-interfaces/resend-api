public import Resend_Types

extension Resend.Path {
    public struct Topics: Sendable {
        package let contract: ResendContracts.API
    }
}

extension Resend.Path {
    public var topics: Resend.Path.Topics { .init(contract: contract) }
}

extension Resend.Path.Topics {
    public func get(limit: Int64? = nil, after: String? = nil, before: String? = nil) async throws(Resend.Failure) -> Resend.ListTopicsResponseSuccess {
        try await self.contract.topics.get(ResendContracts.API.Topics.Request.GetQuery(limit: limit, after: after, before: before))
    }

    public func create(
        name: String,
        defaultSubscription: ResendContracts.API.Topics.Request.Create.DefaultSubscription,
        description: String? = nil,
        visibility: ResendContracts.API.Topics.Request.Create.Visibility? = nil
    ) async throws(Resend.Failure) -> Resend.CreateTopicResponseSuccess {
        try await self.contract.topics.create(ResendContracts.API.Topics.Request.Create(name: name, defaultSubscription: defaultSubscription, description: description, visibility: visibility))
    }
}
