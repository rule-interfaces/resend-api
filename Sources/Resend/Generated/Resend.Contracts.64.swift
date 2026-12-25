extension Resend.Path {
    public struct Webhooks: Sendable {
        let contract: Resend.API
        public func get(limit: Int64? = nil, after: String? = nil, before: String? = nil) async throws(Resend.Failure) -> Resend.ListWebhooksResponse {
            try await self.contract.webhooks.get(Resend.API.Webhooks.Request.GetQueryQuery(limit: limit, after: after, before: before))
        }
        public func create(endpoint: String, events: [String]) async throws(Resend.Failure) -> Resend.CreateWebhookResponse {
            try await self.contract.webhooks.create(Resend.API.Webhooks.Request.Create(endpoint: endpoint, events: events))
        }
    }
}
