extension Resend.Path {
    public struct Inboxes: Sendable {
        let contract: Resend.API
        public func get(limit: Int64? = nil, after: String? = nil, before: String? = nil) async throws(Resend.Failure) -> Resend.ListInboxesResponseSuccess {
            try await self.contract.inboxes.get(Resend.API.Inboxes.Request.GetQueryQuery(limit: limit, after: after, before: before))
        }
        public func create(emailAddress: String, name: String? = nil, fromName: String? = nil, forwarding: Bool? = nil) async throws(Resend.Failure) -> Resend.CreateInboxResponseSuccess {
            try await self.contract.inboxes.create(Resend.API.Inboxes.Request.Create(emailAddress: emailAddress, name: name, fromName: fromName, forwarding: forwarding))
        }
    }
}
