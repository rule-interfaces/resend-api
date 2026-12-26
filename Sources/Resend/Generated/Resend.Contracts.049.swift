public import Coder
import Coder_Macros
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

extension ResendContracts.API.Inboxes.Threads {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Emails: Emails.Interface, Sendable {
        public protocol Interface {
            func get(
                inboxId: String,
                threadId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: ResendContracts.API.Inboxes.Threads.Emails.Request.GetInboxIdThreadIdQuery
            ) async throws(Resend.Failure) -> Resend.ListInboxThreadEmailsResponseSuccess
            func get(
                inboxId: String,
                threadId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                emailId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Resend.Failure) -> Resend.GetInboxThreadEmailResponseSuccess
            func reply(
                inboxId: String,
                threadId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                emailId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: ResendContracts.API.Inboxes.Threads.Emails.Request.ReplyHeaders,
                _ request: ResendContracts.API.Inboxes.Threads.Emails.Request.Reply
            ) async throws(Resend.Failure) -> Resend.ReplyInboxThreadEmailResponseSuccess
            func forward(
                inboxId: String,
                threadId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                emailId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: ResendContracts.API.Inboxes.Threads.Emails.Request.ForwardHeaders,
                _ request: ResendContracts.API.Inboxes.Threads.Emails.Request.Forward
            ) async throws(Resend.Failure) -> Resend.ForwardInboxThreadEmailResponseSuccess
        }
    }
}

extension ResendContracts.API.Inboxes.Threads.Emails: HTTP.Interface {}

extension ResendContracts.API.Inboxes.Threads.Emails.GetInboxIdThreadIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "inboxes"
        \.inboxId
        "threads"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "emails"
        HTTP.Query.form(ResendContracts.API.Inboxes.Threads.Emails.Request.GetInboxIdThreadIdQuery.self)
    }
}

extension ResendContracts.API.Inboxes.Threads.Emails.GetInboxIdThreadIdEmailId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "inboxes"
        \.inboxId
        "threads"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "emails"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension ResendContracts.API.Inboxes.Threads.Emails.Reply: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "inboxes"
        \.inboxId
        "threads"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "emails"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "reply"
        HTTP.Header.record(ResendContracts.API.Inboxes.Threads.Emails.Request.ReplyHeaders.self)
        HTTP.Body.json(ResendContracts.API.Inboxes.Threads.Emails.Request.Reply.self)
    }
}

extension ResendContracts.API.Inboxes.Threads.Emails.Forward: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "inboxes"
        \.inboxId
        "threads"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "emails"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "forward"
        HTTP.Header.record(ResendContracts.API.Inboxes.Threads.Emails.Request.ForwardHeaders.self)
        HTTP.Body.json(ResendContracts.API.Inboxes.Threads.Emails.Request.Forward.self)
    }
}

extension ResendContracts.API.Inboxes.Threads.Emails {
    public enum Request {}
}

extension ResendContracts.API.Inboxes.Threads.Emails.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetInboxIdThreadIdQuery: Hashable, Sendable, Form.Coded {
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

extension ResendContracts.API.Inboxes.Threads.Emails.Request {
    public struct ReplyHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension ResendContracts.API.Inboxes.Threads.Emails.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reply: Hashable, Sendable, JSON.Coded {
        public var cc: ResendContracts.API.Inboxes.Threads.Emails.Request.Reply.Cc?
        public var bcc: ResendContracts.API.Inboxes.Threads.Emails.Request.Reply.Bcc?
        public var html: String?
        public var text: String?
        public var subject: String?
        public var replyAll: Bool?
        public var attachments: [Resend.Attachment]?
        public var headers: [String: String]?

        public init(
            cc: ResendContracts.API.Inboxes.Threads.Emails.Request.Reply.Cc? = nil,
            bcc: ResendContracts.API.Inboxes.Threads.Emails.Request.Reply.Bcc? = nil,
            html: String? = nil,
            text: String? = nil,
            subject: String? = nil,
            replyAll: Bool? = nil,
            attachments: [Resend.Attachment]? = nil,
            headers: [String: String]? = nil
        ) {
            self.cc = cc
            self.bcc = bcc
            self.html = html
            self.text = text
            self.subject = subject
            self.replyAll = replyAll
            self.attachments = attachments
            self.headers = headers
        }
    }
}

extension ResendContracts.API.Inboxes.Threads.Emails.Request {
    public struct ForwardHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension ResendContracts.API.Inboxes.Threads.Emails.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Forward: Hashable, Sendable, JSON.Coded {
        public var to: ResendContracts.API.Inboxes.Threads.Emails.Request.Forward.To
        public var cc: ResendContracts.API.Inboxes.Threads.Emails.Request.Forward.Cc?
        public var bcc: ResendContracts.API.Inboxes.Threads.Emails.Request.Forward.Bcc?
        public var html: String?
        public var text: String?
        public var subject: String?
        public var attachments: [Resend.Attachment]?
        public var headers: [String: String]?

        public init(
            to: ResendContracts.API.Inboxes.Threads.Emails.Request.Forward.To,
            cc: ResendContracts.API.Inboxes.Threads.Emails.Request.Forward.Cc? = nil,
            bcc: ResendContracts.API.Inboxes.Threads.Emails.Request.Forward.Bcc? = nil,
            html: String? = nil,
            text: String? = nil,
            subject: String? = nil,
            attachments: [Resend.Attachment]? = nil,
            headers: [String: String]? = nil
        ) {
            self.to = to
            self.cc = cc
            self.bcc = bcc
            self.html = html
            self.text = text
            self.subject = subject
            self.attachments = attachments
            self.headers = headers
        }
    }
}

extension ResendContracts.API.Inboxes.Threads.Emails.Request.ReplyHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ResendContracts.API.Inboxes.Threads.Emails.Request.ReplyHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension ResendContracts.API.Inboxes.Threads.Emails.Request.Reply.Cc {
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

extension ResendContracts.API.Inboxes.Threads.Emails.Request.Reply.Bcc {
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

extension ResendContracts.API.Inboxes.Threads.Emails.Request.Reply {
    public enum Cc: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension ResendContracts.API.Inboxes.Threads.Emails.Request.Reply {
    public enum Bcc: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension ResendContracts.API.Inboxes.Threads.Emails.Request.ForwardHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ResendContracts.API.Inboxes.Threads.Emails.Request.ForwardHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension ResendContracts.API.Inboxes.Threads.Emails.Request.Forward.To {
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

extension ResendContracts.API.Inboxes.Threads.Emails.Request.Forward.Cc {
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

extension ResendContracts.API.Inboxes.Threads.Emails.Request.Forward.Bcc {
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

extension ResendContracts.API.Inboxes.Threads.Emails.Request.Forward {
    public enum To: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension ResendContracts.API.Inboxes.Threads.Emails.Request.Forward {
    public enum Cc: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension ResendContracts.API.Inboxes.Threads.Emails.Request.Forward {
    public enum Bcc: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}
