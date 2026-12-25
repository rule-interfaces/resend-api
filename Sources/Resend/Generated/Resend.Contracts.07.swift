public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Resend.API.Domains {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ConnectLink: ConnectLink.Interface, Sendable {
        public protocol Interface {
            func get(domainId: String) async throws(Resend.Failure) -> Resend.DomainConnectLinkResponse
        }
    }
}

extension Resend.API.Domains.ConnectLink: HTTP.Interface {}

extension Resend.API.Domains.ConnectLink.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "domains"
        \.domainId
        "connect-link"
    }
}
