public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Resend.API.Suppressions.Batch {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Add: Add.Interface, Sendable {
        public protocol Interface {
            func create(_ request: Resend.API.Suppressions.Batch.Add.Request.Create) async throws(Resend.Failure) -> Resend.BatchAddSuppressionsResponseSuccess
        }
    }
}

extension Resend.API.Suppressions.Batch.Add: HTTP.Interface {}

extension Resend.API.Suppressions.Batch.Add.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "suppressions/batch/add"
        HTTP.Body.json(Resend.API.Suppressions.Batch.Add.Request.Create.self)
    }
}

extension Resend.API.Suppressions.Batch.Add {
    public enum Request {}
}

extension Resend.API.Suppressions.Batch.Add.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var emails: [String]

        public init(emails: [String]) {
            self.emails = emails
        }
    }
}
