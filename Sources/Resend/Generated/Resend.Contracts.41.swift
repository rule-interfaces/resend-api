public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Resend.API.Suppressions.Batch {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Remove: Remove.Interface, Sendable {
        public protocol Interface {
            func create(_ request: Resend.API.Suppressions.Batch.Remove.Request.Create) async throws(Resend.Failure) -> Resend.BatchRemoveSuppressionsResponseSuccess
        }
    }
}

extension Resend.API.Suppressions.Batch.Remove: HTTP.Interface {}

extension Resend.API.Suppressions.Batch.Remove.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "suppressions/batch/remove"
        HTTP.Body.json(Resend.API.Suppressions.Batch.Remove.Request.Create.self)
    }
}

extension Resend.API.Suppressions.Batch.Remove {
    public enum Request {}
}

extension Resend.API.Suppressions.Batch.Remove.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var emails: [String]?
        public var ids: [String]?

        public init(emails: [String]? = nil, ids: [String]? = nil) {
            self.emails = emails
            self.ids = ids
        }
    }
}
