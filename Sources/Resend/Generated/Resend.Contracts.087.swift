public import Resend_Types

extension Resend.Path.Topics {
    public struct Item: Sendable {
        package let contract: ResendContracts.API
        package let id: String
    }
}

extension Resend.Path.Topics {
    public func callAsFunction(_ id: String) -> Resend.Path.Topics.Item { .init(contract: contract, id: id) }
}

extension Resend.Path.Topics.Item {
    public func get() async throws(Resend.Failure) -> Resend.GetTopicResponseSuccess { try await self.contract.topics.get(id: self.id) }

    public func update(
        name: String? = nil,
        description: String? = nil,
        visibility: ResendContracts.API.Topics.Request.Update.Visibility? = nil
    ) async throws(Resend.Failure) -> Resend.UpdateTopicResponseSuccess {
        try await self.contract.topics.update(id: self.id, ResendContracts.API.Topics.Request.Update(name: name, description: description, visibility: visibility))
    }

    public func delete() async throws(Resend.Failure) -> Resend.RemoveTopicResponseSuccess { try await self.contract.topics.delete(id: self.id) }
}
