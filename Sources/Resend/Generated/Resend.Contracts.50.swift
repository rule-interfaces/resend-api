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

extension Resend.API.Inboxes {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Threads: Threads.Interface, Sendable {
        public protocol Interface {
            var search: Resend.API.Inboxes.Threads.Search { get }
            var labels: Resend.API.Inboxes.Threads.Labels { get }
            var emails: Resend.API.Inboxes.Threads.Emails { get }
            func get(inboxId: String, _ query: Resend.API.Inboxes.Threads.Request.GetInboxIdQueryQuery) async throws(Resend.Failure) -> Resend.ListInboxThreadsResponseSuccess
            func get(inboxId: String, threadId: String) async throws(Resend.Failure) -> Resend.GetInboxThreadResponseSuccess
            func update(inboxId: String, threadId: String, _ request: Resend.API.Inboxes.Threads.Request.Update) async throws(Resend.Failure) -> Resend.UpdateInboxThreadResponseSuccess
            func delete(inboxId: String, threadId: String) async throws(Resend.Failure) -> Resend.RemoveInboxThreadResponseSuccess
        }
    }
}

extension Resend.API.Inboxes.Threads: HTTP.Interface {}

extension Resend.API.Inboxes.Threads.GetInboxIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "inboxes"
        \.inboxId
        "threads"
        HTTP.Query.form(Resend.API.Inboxes.Threads.Request.GetInboxIdQueryQuery.self)
    }
}

extension Resend.API.Inboxes.Threads.GetInboxIdThreadId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "inboxes"
        \.inboxId
        "threads"
        \.threadId
    }
}

extension Resend.API.Inboxes.Threads.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "inboxes"
        \.inboxId
        "threads"
        \.threadId
        HTTP.Body.json(Resend.API.Inboxes.Threads.Request.Update.self)
    }
}

extension Resend.API.Inboxes.Threads.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "inboxes"
        \.inboxId
        "threads"
        \.threadId
    }
}

extension Resend.API.Inboxes.Threads {
    public enum Request {}
}

extension Resend.API.Inboxes.Threads.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetInboxIdQueryQuery: Hashable, Sendable, Form.Coded {
        public var folders: Resend.Joined<Resend.API.Inboxes.Threads.Request.GetInboxIdQueryQuery.Folders>?
        public var labels: Resend.Joined<String>?
        public var read: Bool?
        public var limit: Int64?
        public var after: String?
        public var before: String?

        public init(
            folders: Resend.Joined<Resend.API.Inboxes.Threads.Request.GetInboxIdQueryQuery.Folders>? = nil,
            labels: Resend.Joined<String>? = nil,
            read: Bool? = nil,
            limit: Int64? = nil,
            after: String? = nil,
            before: String? = nil
        ) {
            self.folders = folders
            self.labels = labels
            self.read = read
            self.limit = limit
            self.after = after
            self.before = before
        }
    }
}

extension Resend.API.Inboxes.Threads.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var read: Bool?
        public var folder: Resend.API.Inboxes.Threads.Request.Update.Folder?

        public init(read: Bool? = nil, folder: Resend.API.Inboxes.Threads.Request.Update.Folder? = nil) {
            self.read = read
            self.folder = folder
        }
    }
}

extension Resend.API.Inboxes.Threads.Request.GetInboxIdQueryQuery {
    public enum Folders: String, Hashable, Sendable, Form.Coded {
        case inbox
        case archive
        case spam
        case sent
        case trash
    }
}

extension Resend.API.Inboxes.Threads.Request.Update {
    public enum Folder: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case inbox
        case archive
        case spam
        case trash
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "inbox": .inbox
                case "archive": .archive
                case "spam": .spam
                case "trash": .trash
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .inbox: "inbox"
            case .archive: "archive"
            case .spam: "spam"
            case .trash: "trash"
            case .other(let value): value
            }
        }
    }
}
