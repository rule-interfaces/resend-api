public import Resend_Types

extension Resend.Path {
    public struct Inboxes: Sendable {
        package let contract: ResendContracts.API
    }
}

extension Resend.Path {
    public var inboxes: Resend.Path.Inboxes { .init(contract: contract) }
}

extension Resend.Path.Inboxes {
    public func get(limit: Int64? = nil, after: String? = nil, before: String? = nil) async throws(Resend.Failure) -> Resend.ListInboxesResponseSuccess {
        try await self.contract.inboxes.get(ResendContracts.API.Inboxes.Request.GetQuery(limit: limit, after: after, before: before))
    }

    public func create(emailAddress: String, name: String? = nil, fromName: String? = nil, forwarding: Bool? = nil) async throws(Resend.Failure) -> Resend.CreateInboxResponseSuccess {
        try await self.contract.inboxes.create(ResendContracts.API.Inboxes.Request.Create(emailAddress: emailAddress, name: name, fromName: fromName, forwarding: forwarding))
    }
}
