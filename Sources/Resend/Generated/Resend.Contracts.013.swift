public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ResendContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Oauth: Oauth.Interface, Sendable {
        public protocol Interface {
            var grants: ResendContracts.API.Oauth.Grants { get }
        }
    }
}

extension ResendContracts.API.Oauth: HTTP.Interface {}
