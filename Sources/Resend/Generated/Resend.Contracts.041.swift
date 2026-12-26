public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Resend_Types

extension ResendContracts.API.Suppressions.Batch {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Remove: Remove.Interface, Sendable {
        public protocol Interface {
            func create(_ request: ResendContracts.API.Suppressions.Batch.Remove.Request.Create) async throws(Resend.Failure) -> Resend.BatchRemoveSuppressionsResponseSuccess
        }
    }
}

extension ResendContracts.API.Suppressions.Batch.Remove: HTTP.Interface {}

extension ResendContracts.API.Suppressions.Batch.Remove.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "suppressions/batch/remove"
        HTTP.Body.json(ResendContracts.API.Suppressions.Batch.Remove.Request.Create.self)
    }
}

extension ResendContracts.API.Suppressions.Batch.Remove {
    public enum Request {}
}

extension ResendContracts.API.Suppressions.Batch.Remove.Request {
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
