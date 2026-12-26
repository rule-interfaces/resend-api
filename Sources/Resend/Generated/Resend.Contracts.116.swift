public import Coder
public import IETF_RFC_9562
public import Resend_Types

extension Resend.Path.Webhook.SigningSecret {
    public struct Rotate: Sendable {
        package let contract: ResendContracts.API
        package let webhookId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Resend.Path.Webhook.SigningSecret {
    public var rotate: Resend.Path.Webhook.SigningSecret.Rotate { .init(contract: contract, webhookId: webhookId) }
}

extension Resend.Path.Webhook.SigningSecret.Rotate {
    public func create() async throws(Resend.Failure) -> Resend.RotateWebhookSigningSecretResponse { try await self.contract.webhooks.signingSecret.rotate.create(webhookId: self.webhookId) }
}
