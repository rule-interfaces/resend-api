public import Coder
public import IETF_RFC_9562
public import Resend_Types

extension Resend.Path {
    public struct Webhook: Sendable {
        package let contract: ResendContracts.API
        package let webhookId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Resend.Path {
    public func webhook(_ webhookId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Resend.Path.Webhook { .init(contract: contract, webhookId: webhookId) }
}

extension Resend.Path.Webhook {
    public func get() async throws(Resend.Failure) -> Resend.GetWebhookResponse { try await self.contract.webhooks.get(webhookId: self.webhookId) }

    public func update(
        endpoint: String? = nil,
        events: [String]? = nil,
        status: ResendContracts.API.Webhooks.Request.Update.Status? = nil
    ) async throws(Resend.Failure) -> Resend.UpdateWebhookResponse {
        try await self.contract.webhooks.update(webhookId: self.webhookId, ResendContracts.API.Webhooks.Request.Update(endpoint: endpoint, events: events, status: status))
    }

    public func delete() async throws(Resend.Failure) -> Resend.DeleteWebhookResponse { try await self.contract.webhooks.delete(webhookId: self.webhookId) }
}
