public import Coder
public import IETF_RFC_9562
public import Resend_Types

extension Resend.Path.Webhook.Event {
    public struct Attempts: Sendable {
        package let contract: ResendContracts.API
        package let webhookId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let eventId: String
    }
}

extension Resend.Path.Webhook.Event {
    public var attempts: Resend.Path.Webhook.Event.Attempts { .init(contract: contract, webhookId: webhookId, eventId: eventId) }
}

extension Resend.Path.Webhook.Event.Attempts {
    public func get(limit: Int64? = nil, after: String? = nil) async throws(Resend.Failure) -> Resend.ListWebhookEventAttemptsResponse {
        try await self.contract.webhooks.events.attempts.get(
            webhookId: self.webhookId,
            eventId: self.eventId,
            ResendContracts.API.Webhooks.Events.Attempts.Request.GetQuery(limit: limit, after: after)
        )
    }
}
