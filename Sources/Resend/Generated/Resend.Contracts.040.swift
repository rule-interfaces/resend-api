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
    public struct Add: Add.Interface, Sendable {
        public protocol Interface {
            func create(_ request: ResendContracts.API.Suppressions.Batch.Add.Request.Create) async throws(Resend.Failure) -> Resend.BatchAddSuppressionsResponseSuccess
        }
    }
}

extension ResendContracts.API.Suppressions.Batch.Add: HTTP.Interface {}

extension ResendContracts.API.Suppressions.Batch.Add.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "suppressions/batch/add"
        HTTP.Body.json(ResendContracts.API.Suppressions.Batch.Add.Request.Create.self)
    }
}

extension ResendContracts.API.Suppressions.Batch.Add {
    public enum Request {}
}

extension ResendContracts.API.Suppressions.Batch.Add.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var emails: [String]

        public init(emails: [String]) {
            self.emails = emails
        }
    }
}
