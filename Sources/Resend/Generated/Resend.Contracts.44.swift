public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Resend.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Usage: Usage.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Resend.Failure) -> Resend.GetUsageResponseSuccess
        }
    }
}

extension Resend.API.Usage: HTTP.Interface {}

extension Resend.API.Usage.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "usage"
    }
}
