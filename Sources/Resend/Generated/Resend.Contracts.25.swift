public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Resend.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Broadcasts: Broadcasts.Interface, Sendable {
        public protocol Interface {
            var recipients: Resend.API.Broadcasts.Recipients { get }
            var clickedLinks: Resend.API.Broadcasts.ClickedLinks { get }
            func get(_ query: Resend.API.Broadcasts.Request.GetQueryQuery) async throws(Resend.Failure) -> Resend.ListBroadcastsResponseSuccess
            func create(_ request: Resend.API.Broadcasts.Request.Create) async throws(Resend.Failure) -> Resend.CreateBroadcastResponseSuccess
            func get(id: String) async throws(Resend.Failure) -> Resend.GetBroadcastResponseSuccess
            func update(id: String, _ request: Resend.API.Broadcasts.Request.Update) async throws(Resend.Failure) -> Resend.UpdateBroadcastResponseSuccess
            func delete(id: String) async throws(Resend.Failure) -> Resend.RemoveBroadcastResponseSuccess
            func send(id: String, _ request: Resend.API.Broadcasts.Request.Send) async throws(Resend.Failure) -> Resend.SendBroadcastResponseSuccess
            func cancel(id: String) async throws(Resend.Failure) -> Resend.CancelBroadcastResponseSuccess
            func duplicate(id: String) async throws(Resend.Failure) -> Resend.DuplicateBroadcastResponseSuccess
        }
    }
}

extension Resend.API.Broadcasts: HTTP.Interface {}

extension Resend.API.Broadcasts.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "broadcasts"
        HTTP.Query.form(Resend.API.Broadcasts.Request.GetQueryQuery.self)
    }
}

extension Resend.API.Broadcasts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "broadcasts"
        HTTP.Body.json(Resend.API.Broadcasts.Request.Create.self)
    }
}

extension Resend.API.Broadcasts.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "broadcasts"
        \.id
    }
}

extension Resend.API.Broadcasts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "broadcasts"
        \.id
        HTTP.Body.json(Resend.API.Broadcasts.Request.Update.self)
    }
}

extension Resend.API.Broadcasts.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "broadcasts"
        \.id
    }
}

extension Resend.API.Broadcasts.Send: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "broadcasts"
        \.id
        "send"
        HTTP.Body.json(Resend.API.Broadcasts.Request.Send.self)
    }
}

extension Resend.API.Broadcasts.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "broadcasts"
        \.id
        "cancel"
    }
}

extension Resend.API.Broadcasts.Duplicate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "broadcasts"
        \.id
        "duplicate"
    }
}

extension Resend.API.Broadcasts {
    public enum Request {}
}

extension Resend.API.Broadcasts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQueryQuery: Hashable, Sendable, Form.Coded {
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

extension Resend.API.Broadcasts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var segmentId: String
        public var from: String
        public var subject: String
        public var name: String?
        public var audienceId: String?
        public var replyTo: [String]?
        public var previewText: String?
        public var html: String?
        public var text: String?
        public var topicId: String?
        public var send: Bool?
        public var scheduledAt: String?

        public init(
            segmentId: String,
            from: String,
            subject: String,
            name: String? = nil,
            audienceId: String? = nil,
            replyTo: [String]? = nil,
            previewText: String? = nil,
            html: String? = nil,
            text: String? = nil,
            topicId: String? = nil,
            send: Bool? = nil,
            scheduledAt: String? = nil
        ) {
            self.segmentId = segmentId
            self.from = from
            self.subject = subject
            self.name = name
            self.audienceId = audienceId
            self.replyTo = replyTo
            self.previewText = previewText
            self.html = html
            self.text = text
            self.topicId = topicId
            self.send = send
            self.scheduledAt = scheduledAt
        }
    }
}

extension Resend.API.Broadcasts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var audienceId: String?
        public var segmentId: String?
        public var from: String?
        public var subject: String?
        public var replyTo: [String]?
        public var previewText: String?
        public var html: String?
        public var text: String?
        public var topicId: String?

        public init(
            name: String? = nil,
            audienceId: String? = nil,
            segmentId: String? = nil,
            from: String? = nil,
            subject: String? = nil,
            replyTo: [String]? = nil,
            previewText: String? = nil,
            html: String? = nil,
            text: String? = nil,
            topicId: String? = nil
        ) {
            self.name = name
            self.audienceId = audienceId
            self.segmentId = segmentId
            self.from = from
            self.subject = subject
            self.replyTo = replyTo
            self.previewText = previewText
            self.html = html
            self.text = text
            self.topicId = topicId
        }
    }
}

extension Resend.API.Broadcasts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Send: Hashable, Sendable, JSON.Coded {
        public var scheduledAt: String?

        public init(scheduledAt: String? = nil) {
            self.scheduledAt = scheduledAt
        }
    }
}
