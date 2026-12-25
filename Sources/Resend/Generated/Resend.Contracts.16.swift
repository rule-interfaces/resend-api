public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Resend.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SecurityChecks: SecurityChecks.Interface, Sendable {
        public protocol Interface {
            var recheck: Resend.API.SecurityChecks.Recheck { get }
            var findings: Resend.API.SecurityChecks.Findings { get }
            func list() async throws(Resend.Failure) -> Resend.ListSecurityChecksResponse
            func get(securityCheckId: String) async throws(Resend.Failure) -> Resend.SecurityCheck
        }
    }
}

extension Resend.API.SecurityChecks: HTTP.Interface {}

extension Resend.API.SecurityChecks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "security-checks"
    }
}

extension Resend.API.SecurityChecks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "security-checks"
        \.securityCheckId
    }
}
