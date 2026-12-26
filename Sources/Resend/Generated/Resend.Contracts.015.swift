public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Resend_Types

extension ResendContracts.API.SecurityChecks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Findings: Findings.Interface, Sendable {
        public protocol Interface {
            func list(securityCheckId: String) async throws(Resend.Failure) -> Resend.ListSecurityCheckFindingsResponse
        }
    }
}

extension ResendContracts.API.SecurityChecks.Findings: HTTP.Interface {}

extension ResendContracts.API.SecurityChecks.Findings.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "security-checks"
        \.securityCheckId
        "findings"
    }
}
