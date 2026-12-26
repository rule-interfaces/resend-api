public import Coder
public import IETF_RFC_9562
public import Resend_Types

extension Resend.Path.Webhook {
    public struct Event: Sendable {
        package let contract: ResendContracts.API
        package let webhookId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let eventId: String
    }
}

extension Resend.Path.Webhook {
    public func event(_ eventId: String) -> Resend.Path.Webhook.Event { .init(contract: contract, webhookId: webhookId, eventId: eventId) }
}

extension Resend.Path.Webhook.Event {
    public func get() async throws(Resend.Failure) -> Resend.GetWebhookEventResponse { try await self.contract.webhooks.events.get(webhookId: self.webhookId, eventId: self.eventId) }

    public func replay() async throws(Resend.Failure) -> Resend.ReplayWebhookEventResponse { try await self.contract.webhooks.events.replay(webhookId: self.webhookId, eventId: self.eventId) }
}
