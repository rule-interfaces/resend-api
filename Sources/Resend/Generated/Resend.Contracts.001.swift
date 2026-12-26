import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Resend_Types

extension ResendContracts.API.Emails {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batch: Batch.Interface, Sendable {
        public protocol Interface {
            func create(_ headers: ResendContracts.API.Emails.Batch.Request.CreateHeaders, _ request: [Resend.SendEmailRequest]) async throws(Resend.Failure) -> Resend.CreateBatchEmailsResponse
        }
    }
}

extension ResendContracts.API.Emails.Batch: HTTP.Interface {}

extension ResendContracts.API.Emails.Batch.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "emails/batch"
        HTTP.Header.record(ResendContracts.API.Emails.Batch.Request.CreateHeaders.self)
        HTTP.Body.json([Resend.SendEmailRequest].self)
    }
}

extension ResendContracts.API.Emails.Batch {
    public enum Request {}
}

extension ResendContracts.API.Emails.Batch.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension ResendContracts.API.Emails.Batch.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ResendContracts.API.Emails.Batch.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
