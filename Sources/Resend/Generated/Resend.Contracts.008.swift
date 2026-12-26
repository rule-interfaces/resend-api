public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Resend_Types

extension ResendContracts.API.Domains.Claim {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Verify: Verify.Interface, Sendable {
        public protocol Interface {
            func create(domainId: String) async throws(Resend.Failure) -> Resend.DomainClaim
        }
    }
}

extension ResendContracts.API.Domains.Claim.Verify: HTTP.Interface {}

extension ResendContracts.API.Domains.Claim.Verify.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "domains"
        \.domainId
        "claim/verify"
    }
}
