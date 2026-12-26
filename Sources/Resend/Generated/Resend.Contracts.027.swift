public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ResendContracts.API.Webhooks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SigningSecret: SigningSecret.Interface, Sendable {
        public protocol Interface {
            var rotate: ResendContracts.API.Webhooks.SigningSecret.Rotate { get }
        }
    }
}

extension ResendContracts.API.Webhooks.SigningSecret: HTTP.Interface {}
