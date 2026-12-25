public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Resend.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Oauth: Oauth.Interface, Sendable {
        public protocol Interface {
            var grants: Resend.API.Oauth.Grants { get }
        }
    }
}

extension Resend.API.Oauth: HTTP.Interface {}
