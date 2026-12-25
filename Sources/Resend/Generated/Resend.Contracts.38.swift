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
public import JSON
public import JSON_Macros

extension Resend.API.Events {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Send: Send.Interface, Sendable {
        public protocol Interface {
            func create(_ headers: Resend.API.Events.Send.Request.CreateHeaders, _ request: Resend.API.Events.Send.Request.Create) async throws(Resend.Failure) -> Resend.SendEventResponse
        }
    }
}

extension Resend.API.Events.Send: HTTP.Interface {}

extension Resend.API.Events.Send.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "events/send"
        HTTP.Header.record(Resend.API.Events.Send.Request.CreateHeaders.self)
        HTTP.Body.json(Resend.API.Events.Send.Request.Create.self)
    }
}

extension Resend.API.Events.Send {
    public enum Request {}
}

extension Resend.API.Events.Send.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }

        public static var names: [String] { ["Idempotency-Key"] }
        public static var lists: [String] { [] }
        public static var prefixes: [String] { [] }

        public init(values: Values, prefixed: [String: [String: String]]) {
            self.init(idempotencyKey: values.idempotencyKey)
        }

        public var values: Values { .init(idempotencyKey: idempotencyKey) }

        public var prefixed: [String: [String: String]] { [:] }

        @Form(keys: .snake, arrays: .repeated)
        public struct Values: Hashable, Sendable, Form.Coded {
            @Named("Idempotency-Key")
            public var idempotencyKey: String?

            public init(idempotencyKey: String? = nil) {
                self.idempotencyKey = idempotencyKey
            }
        }
    }
}

extension Resend.API.Events.Send.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var event: String
        public var contactId: String?
        public var email: String?
        public var payload: JSON?

        public init(event: String, contactId: String? = nil, email: String? = nil, payload: JSON? = nil) {
            self.event = event
            self.contactId = contactId
            self.email = email
            self.payload = payload
        }
    }
}
