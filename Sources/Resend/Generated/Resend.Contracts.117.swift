public import Coder
public import IETF_RFC_9562
public import Resend_Types

extension Resend.Path.Webhook {
    public struct Events: Sendable {
        package let contract: ResendContracts.API
        package let webhookId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Resend.Path.Webhook {
    public var events: Resend.Path.Webhook.Events { .init(contract: contract, webhookId: webhookId) }
}

extension Resend.Path.Webhook.Events {
    public func get(limit: Int64? = nil, after: String? = nil) async throws(Resend.Failure) -> Resend.ListWebhookEventsResponse {
        try await self.contract.webhooks.events.get(webhookId: self.webhookId, ResendContracts.API.Webhooks.Events.Request.GetWebhookIdQuery(limit: limit, after: after))
    }
}
