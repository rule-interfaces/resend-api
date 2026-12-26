public import Coder
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_9562
public import Resend_Types

extension ResendContracts.API.Webhooks.SigningSecret {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rotate: Rotate.Interface, Sendable {
        public protocol Interface {
            func create(webhookId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Resend.Failure) -> Resend.RotateWebhookSigningSecretResponse
        }
    }
}

extension ResendContracts.API.Webhooks.SigningSecret.Rotate: HTTP.Interface {}

extension ResendContracts.API.Webhooks.SigningSecret.Rotate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "webhooks"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "signing-secret/rotate"
    }
}
