public import Coder
import Coder_Macros
public import Email
import Email_Form
import Email_JSON
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Resend_Types

extension ResendContracts.API.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Send: Send.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: ResendContracts.API.Events.Send.Request.CreateHeaders,
                _ request: ResendContracts.API.Events.Send.Request.Create
            ) async throws(Resend.Failure) -> Resend.SendEventResponse
        }
    }
}

extension ResendContracts.API.Events.Send: HTTP.Interface {}

extension ResendContracts.API.Events.Send.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "events/send"
        HTTP.Header.record(ResendContracts.API.Events.Send.Request.CreateHeaders.self)
        HTTP.Body.json(ResendContracts.API.Events.Send.Request.Create.self)
    }
}

extension ResendContracts.API.Events.Send {
    public enum Request {}
}

extension ResendContracts.API.Events.Send.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension ResendContracts.API.Events.Send.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var event: String
        public var contactId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var payload: JSON?

        public init(event: String, contactId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, email: Coder::Coder.Text<Email::Email.Address>? = nil, payload: JSON? = nil) {
            self.event = event
            self.contactId = contactId
            self.email = email
            self.payload = payload
        }
    }
}

extension ResendContracts.API.Events.Send.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ResendContracts.API.Events.Send.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
