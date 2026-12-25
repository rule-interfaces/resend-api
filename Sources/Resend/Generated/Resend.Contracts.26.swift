public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Resend.API.Webhooks.SigningSecret {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rotate: Rotate.Interface, Sendable {
        public protocol Interface {
            func create(webhookId: String) async throws(Resend.Failure) -> Resend.RotateWebhookSigningSecretResponse
        }
    }
}

extension Resend.API.Webhooks.SigningSecret.Rotate: HTTP.Interface {}

extension Resend.API.Webhooks.SigningSecret.Rotate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "webhooks"
        \.webhookId
        "signing-secret/rotate"
    }
}
