public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Resend_Types

extension ResendContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SecurityChecks: SecurityChecks.Interface, Sendable {
        public protocol Interface {
            var recheck: ResendContracts.API.SecurityChecks.Recheck { get }
            var findings: ResendContracts.API.SecurityChecks.Findings { get }
            func list() async throws(Resend.Failure) -> Resend.ListSecurityChecksResponse
            func get(securityCheckId: String) async throws(Resend.Failure) -> Resend.SecurityCheck
        }
    }
}

extension ResendContracts.API.SecurityChecks: HTTP.Interface {}

extension ResendContracts.API.SecurityChecks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "security-checks"
    }
}

extension ResendContracts.API.SecurityChecks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "security-checks"
        \.securityCheckId
    }
}
