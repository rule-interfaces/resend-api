public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Resend_Types

extension ResendContracts.API.Domains {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ConnectLink: ConnectLink.Interface, Sendable {
        public protocol Interface {
            func get(domainId: String) async throws(Resend.Failure) -> Resend.DomainConnectLinkResponse
        }
    }
}

extension ResendContracts.API.Domains.ConnectLink: HTTP.Interface {}

extension ResendContracts.API.Domains.ConnectLink.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "domains"
        \.domainId
        "connect-link"
    }
}
