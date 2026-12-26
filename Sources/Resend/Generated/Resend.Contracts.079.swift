public import Resend_Types

extension Resend.Path.Broadcasts {
    public struct Item: Sendable {
        package let contract: ResendContracts.API
        package let id: String
    }
}

extension Resend.Path.Broadcasts {
    public func callAsFunction(_ id: String) -> Resend.Path.Broadcasts.Item { .init(contract: contract, id: id) }
}

extension Resend.Path.Broadcasts.Item {
    public func get() async throws(Resend.Failure) -> Resend.GetBroadcastResponseSuccess { try await self.contract.broadcasts.get(id: self.id) }

    public func update(
        name: String? = nil,
        audienceId: String? = nil,
        segmentId: String? = nil,
        from: String? = nil,
        subject: String? = nil,
        replyTo: [String]? = nil,
        previewText: String? = nil,
        html: String? = nil,
        text: String? = nil,
        topicId: String? = nil
    ) async throws(Resend.Failure) -> Resend.UpdateBroadcastResponseSuccess {
        try await self.contract.broadcasts.update(
            id: self.id,
            ResendContracts.API.Broadcasts.Request.Update(
                name: name,
                audienceId: audienceId,
                segmentId: segmentId,
                from: from,
                subject: subject,
                replyTo: replyTo,
                previewText: previewText,
                html: html,
                text: text,
                topicId: topicId
            )
        )
    }

    public func delete() async throws(Resend.Failure) -> Resend.RemoveBroadcastResponseSuccess { try await self.contract.broadcasts.delete(id: self.id) }

    public func send(scheduledAt: String? = nil) async throws(Resend.Failure) -> Resend.SendBroadcastResponseSuccess {
        try await self.contract.broadcasts.send(id: self.id, ResendContracts.API.Broadcasts.Request.Send(scheduledAt: scheduledAt))
    }

    public func cancel() async throws(Resend.Failure) -> Resend.CancelBroadcastResponseSuccess { try await self.contract.broadcasts.cancel(id: self.id) }

    public func duplicate() async throws(Resend.Failure) -> Resend.DuplicateBroadcastResponseSuccess { try await self.contract.broadcasts.duplicate(id: self.id) }
}
