public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Resend.API.SecurityChecks {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Recheck: Recheck.Interface, Sendable {
        public protocol Interface {
            func create() async throws(Resend.Failure) -> Resend.RecheckSecurityChecksResponse
        }
    }
}

extension Resend.API.SecurityChecks.Recheck: HTTP.Interface {}

extension Resend.API.SecurityChecks.Recheck.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "security-checks/recheck"
    }
}
