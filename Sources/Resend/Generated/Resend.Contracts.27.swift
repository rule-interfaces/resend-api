public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Resend.API.Webhooks {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SigningSecret: SigningSecret.Interface, Sendable {
        public protocol Interface {
            var rotate: Resend.API.Webhooks.SigningSecret.Rotate { get }
        }
    }
}

extension Resend.API.Webhooks.SigningSecret: HTTP.Interface {}
