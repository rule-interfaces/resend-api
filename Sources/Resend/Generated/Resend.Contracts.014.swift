public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Resend_Types

extension ResendContracts.API.SecurityChecks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Recheck: Recheck.Interface, Sendable {
        public protocol Interface {
            func create() async throws(Resend.Failure) -> Resend.RecheckSecurityChecksResponse
        }
    }
}

extension ResendContracts.API.SecurityChecks.Recheck: HTTP.Interface {}

extension ResendContracts.API.SecurityChecks.Recheck.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "security-checks/recheck"
    }
}
