public import Coder
public import Form
public import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Resend_Types

extension ResendContracts.API.Inboxes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Threads: Threads.Interface, Sendable {
        public protocol Interface {
            var search: ResendContracts.API.Inboxes.Threads.Search { get }
            var labels: ResendContracts.API.Inboxes.Threads.Labels { get }
            var emails: ResendContracts.API.Inboxes.Threads.Emails { get }
            func get(inboxId: String, _ query: ResendContracts.API.Inboxes.Threads.Request.GetInboxIdQuery) async throws(Resend.Failure) -> Resend.ListInboxThreadsResponseSuccess
            func get(inboxId: String, threadId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Resend.Failure) -> Resend.GetInboxThreadResponseSuccess
            func update(
                inboxId: String,
                threadId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: ResendContracts.API.Inboxes.Threads.Request.Update
            ) async throws(Resend.Failure) -> Resend.UpdateInboxThreadResponseSuccess
            func delete(inboxId: String, threadId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Resend.Failure) -> Resend.RemoveInboxThreadResponseSuccess
        }
    }
}

extension ResendContracts.API.Inboxes.Threads: HTTP.Interface {}

extension ResendContracts.API.Inboxes.Threads.GetInboxIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "inboxes"
        \.inboxId
        "threads"
        HTTP.Query.form(ResendContracts.API.Inboxes.Threads.Request.GetInboxIdQuery.self)
    }
}

extension ResendContracts.API.Inboxes.Threads.GetInboxIdThreadId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("inboxes/{}/threads/search")
        "inboxes"
        \.inboxId
        "threads"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension ResendContracts.API.Inboxes.Threads.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "inboxes"
        \.inboxId
        "threads"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(ResendContracts.API.Inboxes.Threads.Request.Update.self)
    }
}

extension ResendContracts.API.Inboxes.Threads.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "inboxes"
        \.inboxId
        "threads"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension ResendContracts.API.Inboxes.Threads {
    public enum Request {}
}

extension ResendContracts.API.Inboxes.Threads.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetInboxIdQuery: Hashable, Sendable, Form.Coded {
        public var folders: Resend.Joined<ResendContracts.API.Inboxes.Threads.Request.GetInboxIdQuery.Folders>?
        public var labels: Resend.Joined<Coder::Coder.Text<IETF.RFC.`9562`.UUID>>?
        public var read: Bool?
        public var limit: Int64?
        public var after: String?
        public var before: String?

        public init(
            folders: Resend.Joined<ResendContracts.API.Inboxes.Threads.Request.GetInboxIdQuery.Folders>? = nil,
            labels: Resend.Joined<Coder::Coder.Text<IETF.RFC.`9562`.UUID>>? = nil,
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

extension ResendContracts.API.Inboxes.Threads.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var read: Bool?
        public var folder: ResendContracts.API.Inboxes.Threads.Request.Update.Folder?

        public init(read: Bool? = nil, folder: ResendContracts.API.Inboxes.Threads.Request.Update.Folder? = nil) {
            self.read = read
            self.folder = folder
        }
    }
}

extension ResendContracts.API.Inboxes.Threads.Request.GetInboxIdQuery.Folders {
    public var description: String { rawValue }
}

extension ResendContracts.API.Inboxes.Threads.Request.GetInboxIdQuery {
    public enum Folders: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inbox
        case archive
        case spam
        case sent
        case trash
    }
}

extension ResendContracts.API.Inboxes.Threads.Request.Update.Folder {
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

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inbox: "inbox"
        case .archive: "archive"
        case .spam: "spam"
        case .trash: "trash"
        case .other(let value): value
        }
    }
}

extension ResendContracts.API.Inboxes.Threads.Request.Update {
    public enum Folder: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inbox
        case archive
        case spam
        case trash
        case other(String)
    }
}
