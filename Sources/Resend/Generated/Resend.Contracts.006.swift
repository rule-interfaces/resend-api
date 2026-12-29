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
public import Resend_Types

extension ResendContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Emails: Emails.Interface, Sendable {
        public protocol Interface {
            var batch: ResendContracts.API.Emails.Batch { get }
            var attachments: ResendContracts.API.Emails.Attachments { get }
            var receiving: ResendContracts.API.Emails.Receiving { get }
            var metrics: ResendContracts.API.Emails.Metrics { get }
            func get(_ query: ResendContracts.API.Emails.Request.GetQuery) async throws(Resend.Failure) -> Resend.ListEmailsResponse
            func create(_ headers: ResendContracts.API.Emails.Request.CreateHeaders, _ request: ResendContracts.API.Emails.Request.Create) async throws(Resend.Failure) -> Resend.SendEmailResponse
            func get(emailId: String) async throws(Resend.Failure) -> Resend.Email
            func update(emailId: String, _ request: ResendContracts.API.Emails.Request.Update) async throws(Resend.Failure) -> Resend.UpdateEmailResponse
            func cancel(emailId: String) async throws(Resend.Failure) -> Resend.UpdateEmailResponse
            func share(emailId: String, _ request: ResendContracts.API.Emails.Request.Share) async throws(Resend.Failure) -> Resend.ShareEmailResponse
        }
    }
}

extension ResendContracts.API.Emails: HTTP.Interface {}

extension ResendContracts.API.Emails.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "emails"
        HTTP.Query.form(ResendContracts.API.Emails.Request.GetQuery.self)
    }
}

extension ResendContracts.API.Emails.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "emails"
        HTTP.Header.record(ResendContracts.API.Emails.Request.CreateHeaders.self)
        HTTP.Body.json(ResendContracts.API.Emails.Request.Create.self)
    }
}

extension ResendContracts.API.Emails.GetEmailId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("emails/metrics", "emails/receiving")
        "emails"
        \.emailId
    }
}

extension ResendContracts.API.Emails.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "emails"
        \.emailId
        HTTP.Body.json(ResendContracts.API.Emails.Request.Update.self)
    }
}

extension ResendContracts.API.Emails.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "emails"
        \.emailId
        "cancel"
    }
}

extension ResendContracts.API.Emails.Share: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "emails"
        \.emailId
        "share"
        HTTP.Body.json(ResendContracts.API.Emails.Request.Share.self)
    }
}

extension ResendContracts.API.Emails {
    public enum Request {}
}

extension ResendContracts.API.Emails.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var after: String?
        public var before: String?

        public init(limit: Int64? = nil, after: String? = nil, before: String? = nil) {
            self.limit = limit
            self.after = after
            self.before = before
        }
    }
}

extension ResendContracts.API.Emails.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension ResendContracts.API.Emails.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var from: String
        public var to: ResendContracts.API.Emails.Request.Create.To
        public var subject: String
        public var bcc: ResendContracts.API.Emails.Request.Create.Bcc?
        public var cc: ResendContracts.API.Emails.Request.Create.Cc?
        public var replyTo: ResendContracts.API.Emails.Request.Create.ReplyTo?
        public var html: String?
        public var text: String?
        public var template: ResendContracts.API.Emails.Request.Create.Template?
        public var headers: [String: String]?
        public var scheduledAt: String?
        public var attachments: [Resend.Attachment]?
        public var tags: [Resend.Tag]?
        public var topicId: String?

        public init(
            from: String,
            to: ResendContracts.API.Emails.Request.Create.To,
            subject: String,
            bcc: ResendContracts.API.Emails.Request.Create.Bcc? = nil,
            cc: ResendContracts.API.Emails.Request.Create.Cc? = nil,
            replyTo: ResendContracts.API.Emails.Request.Create.ReplyTo? = nil,
            html: String? = nil,
            text: String? = nil,
            template: ResendContracts.API.Emails.Request.Create.Template? = nil,
            headers: [String: String]? = nil,
            scheduledAt: String? = nil,
            attachments: [Resend.Attachment]? = nil,
            tags: [Resend.Tag]? = nil,
            topicId: String? = nil
        ) {
            self.from = from
            self.to = to
            self.subject = subject
            self.bcc = bcc
            self.cc = cc
            self.replyTo = replyTo
            self.html = html
            self.text = text
            self.template = template
            self.headers = headers
            self.scheduledAt = scheduledAt
            self.attachments = attachments
            self.tags = tags
            self.topicId = topicId
        }
    }
}

extension ResendContracts.API.Emails.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var scheduledAt: String

        public init(scheduledAt: String) {
            self.scheduledAt = scheduledAt
        }
    }
}

extension ResendContracts.API.Emails.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Share: Hashable, Sendable, JSON.Coded {
        public var expiresIn: String?

        public init(expiresIn: String? = nil) {
            self.expiresIn = expiresIn
        }
    }
}

extension ResendContracts.API.Emails.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ResendContracts.API.Emails.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension ResendContracts.API.Emails.Request.Create.To {
    public static var coder: Resend.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ResendContracts.API.Emails.Request.Create.Bcc {
    public static var coder: Resend.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ResendContracts.API.Emails.Request.Create.Cc {
    public static var coder: Resend.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ResendContracts.API.Emails.Request.Create.ReplyTo {
    public static var coder: Resend.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ResendContracts.API.Emails.Request.Create.Template.Variables {
    public static var coder: Resend.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ResendContracts.API.Emails.Request.Create.Template {
    public enum Variables: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension ResendContracts.API.Emails.Request.Create {
    public enum To: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension ResendContracts.API.Emails.Request.Create {
    public enum Bcc: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension ResendContracts.API.Emails.Request.Create {
    public enum Cc: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension ResendContracts.API.Emails.Request.Create {
    public enum ReplyTo: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension ResendContracts.API.Emails.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Template: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var variables: [String: ResendContracts.API.Emails.Request.Create.Template.Variables]?

        public init(id: String, variables: [String: ResendContracts.API.Emails.Request.Create.Template.Variables]? = nil) {
            self.id = id
            self.variables = variables
        }
    }
}
