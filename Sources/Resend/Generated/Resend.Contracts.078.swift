public import Resend_Types

extension Resend.Path {
    public struct Broadcasts: Sendable {
        package let contract: ResendContracts.API
    }
}

extension Resend.Path {
    public var broadcasts: Resend.Path.Broadcasts { .init(contract: contract) }
}

extension Resend.Path.Broadcasts {
    public func get(limit: Int64? = nil, after: String? = nil, before: String? = nil) async throws(Resend.Failure) -> Resend.ListBroadcastsResponseSuccess {
        try await self.contract.broadcasts.get(ResendContracts.API.Broadcasts.Request.GetQuery(limit: limit, after: after, before: before))
    }

    public func create(
        segmentId: String,
        from: String,
        subject: String,
        name: String? = nil,
        audienceId: String? = nil,
        replyTo: [String]? = nil,
        previewText: String? = nil,
        html: String? = nil,
        text: String? = nil,
        topicId: String? = nil,
        send: Bool? = nil,
        scheduledAt: String? = nil
    ) async throws(Resend.Failure) -> Resend.CreateBroadcastResponseSuccess {
        try await self.contract.broadcasts.create(
            ResendContracts.API.Broadcasts.Request.Create(
                segmentId: segmentId,
                from: from,
                subject: subject,
                name: name,
                audienceId: audienceId,
                replyTo: replyTo,
                previewText: previewText,
                html: html,
                text: text,
                topicId: topicId,
                send: send,
                scheduledAt: scheduledAt
            )
        )
    }
}
