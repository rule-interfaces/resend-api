public import Coder
public import IETF_RFC_9562
public import Resend_Types

extension Resend.Path.Webhook {
    public struct SigningSecret: Sendable {
        package let contract: ResendContracts.API
        package let webhookId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Resend.Path.Webhook {
    public var signingSecret: Resend.Path.Webhook.SigningSecret { .init(contract: contract, webhookId: webhookId) }
}
