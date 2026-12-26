public import Resend_Types

extension Resend.Path.Broadcasts.Item {
    public struct ClickedLinks: Sendable {
        package let contract: ResendContracts.API
        package let id: String
    }
}

extension Resend.Path.Broadcasts.Item {
    public var clickedLinks: Resend.Path.Broadcasts.Item.ClickedLinks { .init(contract: contract, id: id) }
}

extension Resend.Path.Broadcasts.Item.ClickedLinks {
    public func get(limit: Int64? = nil, after: String? = nil, before: String? = nil) async throws(Resend.Failure) -> Resend.ListBroadcastClickedLinksResponseSuccess {
        try await self.contract.broadcasts.clickedLinks.get(id: self.id, ResendContracts.API.Broadcasts.ClickedLinks.Request.GetQuery(limit: limit, after: after, before: before))
    }
}
