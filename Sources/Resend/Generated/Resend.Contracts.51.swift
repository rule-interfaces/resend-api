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

extension Resend.API.Inboxes {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Drafts: Drafts.Interface, Sendable {
        public protocol Interface {
            func get(inboxId: String, _ query: Resend.API.Inboxes.Drafts.Request.GetInboxIdQueryQuery) async throws(Resend.Failure) -> Resend.ListInboxDraftsResponseSuccess
            func create(
                inboxId: String,
                _ headers: Resend.API.Inboxes.Drafts.Request.CreateHeaders,
                _ request: Resend.API.Inboxes.Drafts.Request.Create
            ) async throws(Resend.Failure) -> Resend.CreateInboxDraftResponseSuccess
            func get(inboxId: String, draftId: String) async throws(Resend.Failure) -> Resend.GetInboxDraftResponseSuccess
            func update(inboxId: String, draftId: String, _ request: Resend.API.Inboxes.Drafts.Request.Update) async throws(Resend.Failure) -> Resend.UpdateInboxDraftResponseSuccess
            func delete(inboxId: String, draftId: String) async throws(Resend.Failure) -> Resend.RemoveInboxDraftResponseSuccess
            func send(
                inboxId: String,
                draftId: String,
                _ headers: Resend.API.Inboxes.Drafts.Request.SendHeaders,
                _ request: Resend.API.Inboxes.Drafts.Request.Send
            ) async throws(Resend.Failure) -> Resend.SendInboxDraftResponseSuccess
        }
    }
}

extension Resend.API.Inboxes.Drafts: HTTP.Interface {}

extension Resend.API.Inboxes.Drafts.GetInboxIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "inboxes"
        \.inboxId
        "drafts"
        HTTP.Query.form(Resend.API.Inboxes.Drafts.Request.GetInboxIdQueryQuery.self)
    }
}

extension Resend.API.Inboxes.Drafts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "inboxes"
        \.inboxId
        "drafts"
        HTTP.Header.record(Resend.API.Inboxes.Drafts.Request.CreateHeaders.self)
        HTTP.Body.json(Resend.API.Inboxes.Drafts.Request.Create.self)
    }
}

extension Resend.API.Inboxes.Drafts.GetInboxIdDraftId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "inboxes"
        \.inboxId
        "drafts"
        \.draftId
    }
}

extension Resend.API.Inboxes.Drafts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "inboxes"
        \.inboxId
        "drafts"
        \.draftId
        HTTP.Body.json(Resend.API.Inboxes.Drafts.Request.Update.self)
    }
}

extension Resend.API.Inboxes.Drafts.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "inboxes"
        \.inboxId
        "drafts"
        \.draftId
    }
}

extension Resend.API.Inboxes.Drafts.Send: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "inboxes"
        \.inboxId
        "drafts"
        \.draftId
        "send"
        HTTP.Header.record(Resend.API.Inboxes.Drafts.Request.SendHeaders.self)
        HTTP.Body.json(Resend.API.Inboxes.Drafts.Request.Send.self)
    }
}

extension Resend.API.Inboxes.Drafts {
    public enum Request {}
}

extension Resend.API.Inboxes.Drafts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetInboxIdQueryQuery: Hashable, Sendable, Form.Coded {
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

extension Resend.API.Inboxes.Drafts.Request {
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

extension Resend.API.Inboxes.Drafts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var to: Resend.API.Inboxes.Drafts.Request.Create.To?
        public var cc: Resend.API.Inboxes.Drafts.Request.Create.Cc?
        public var bcc: Resend.API.Inboxes.Drafts.Request.Create.Bcc?
        public var subject: String?
        public var html: String?
        public var text: String?
        public var attachments: [Resend.InboxDraftAttachmentInput]?
        public var threadId: String?
        public var replyToEmailId: String?

        public init(
            to: Resend.API.Inboxes.Drafts.Request.Create.To? = nil,
            cc: Resend.API.Inboxes.Drafts.Request.Create.Cc? = nil,
            bcc: Resend.API.Inboxes.Drafts.Request.Create.Bcc? = nil,
            subject: String? = nil,
            html: String? = nil,
            text: String? = nil,
            attachments: [Resend.InboxDraftAttachmentInput]? = nil,
            threadId: String? = nil,
            replyToEmailId: String? = nil
        ) {
            self.to = to
            self.cc = cc
            self.bcc = bcc
            self.subject = subject
            self.html = html
            self.text = text
            self.attachments = attachments
            self.threadId = threadId
            self.replyToEmailId = replyToEmailId
        }
    }
}

extension Resend.API.Inboxes.Drafts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var to: Resend.API.Inboxes.Drafts.Request.Update.To?
        public var cc: Resend.API.Inboxes.Drafts.Request.Update.Cc?
        public var bcc: Resend.API.Inboxes.Drafts.Request.Update.Bcc?
        public var subject: String?
        public var html: String?
        public var text: String?
        public var attachments: [Resend.InboxDraftAttachmentInput]?

        public init(
            to: Resend.API.Inboxes.Drafts.Request.Update.To? = nil,
            cc: Resend.API.Inboxes.Drafts.Request.Update.Cc? = nil,
            bcc: Resend.API.Inboxes.Drafts.Request.Update.Bcc? = nil,
            subject: String? = nil,
            html: String? = nil,
            text: String? = nil,
            attachments: [Resend.InboxDraftAttachmentInput]? = nil
        ) {
            self.to = to
            self.cc = cc
            self.bcc = bcc
            self.subject = subject
            self.html = html
            self.text = text
            self.attachments = attachments
        }
    }
}

extension Resend.API.Inboxes.Drafts.Request {
    public struct SendHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension Resend.API.Inboxes.Drafts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Send: Hashable, Sendable, JSON.Coded {
        public var headers: [String: String]?

        public init(headers: [String: String]? = nil) {
            self.headers = headers
        }
    }
}

extension Resend.API.Inboxes.Drafts.Request.Create {
    public enum To: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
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
}

extension Resend.API.Inboxes.Drafts.Request.Create {
    public enum Cc: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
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
}

extension Resend.API.Inboxes.Drafts.Request.Create {
    public enum Bcc: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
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
}

extension Resend.API.Inboxes.Drafts.Request.Update {
    public enum To: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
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
}

extension Resend.API.Inboxes.Drafts.Request.Update {
    public enum Cc: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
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
}

extension Resend.API.Inboxes.Drafts.Request.Update {
    public enum Bcc: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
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
}
