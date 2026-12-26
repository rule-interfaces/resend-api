public import Resend_Types

extension Resend.Path.Broadcasts.Item {
    public struct Recipients: Sendable {
        package let contract: ResendContracts.API
        package let id: String
    }
}

extension Resend.Path.Broadcasts.Item {
    public var recipients: Resend.Path.Broadcasts.Item.Recipients { .init(contract: contract, id: id) }
}

extension Resend.Path.Broadcasts.Item.Recipients {
    public func get(
        type: ResendContracts.API.Broadcasts.Recipients.Request.GetQuery.TypeValue,
        email: String? = nil,
        bounceType: ResendContracts.API.Broadcasts.Recipients.Request.GetQuery.BounceType? = nil,
        limit: Int64? = nil,
        after: String? = nil,
        before: String? = nil
    ) async throws(Resend.Failure) -> Resend.ListBroadcastRecipientsResponseSuccess {
        try await self.contract.broadcasts.recipients.get(
            id: self.id,
            ResendContracts.API.Broadcasts.Recipients.Request.GetQuery(type: type, email: email, bounceType: bounceType, limit: limit, after: after, before: before)
        )
    }
}
