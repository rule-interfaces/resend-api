public import Coder
public import Form
public import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_9562
public import Resend_Types

extension ResendContracts.API.Inboxes.Threads {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func get(inboxId: String, _ query: ResendContracts.API.Inboxes.Threads.Search.Request.GetQuery) async throws(Resend.Failure) -> Resend.SearchInboxThreadsResponseSuccess
        }
    }
}

extension ResendContracts.API.Inboxes.Threads.Search: HTTP.Interface {}

extension ResendContracts.API.Inboxes.Threads.Search.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "inboxes"
        \.inboxId
        "threads/search"
        HTTP.Query.form(ResendContracts.API.Inboxes.Threads.Search.Request.GetQuery.self)
    }
}

extension ResendContracts.API.Inboxes.Threads.Search {
    public enum Request {}
}

extension ResendContracts.API.Inboxes.Threads.Search.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var query: String?
        public var from: Resend.Joined<String>?
        public var to: Resend.Joined<String>?
        public var cc: Resend.Joined<String>?
        public var bcc: Resend.Joined<String>?
        public var hasAttachment: Bool?
        public var startDate: String?
        public var endDate: String?
        public var folders: Resend.Joined<ResendContracts.API.Inboxes.Threads.Search.Request.GetQuery.Folders>?
        public var labels: Resend.Joined<Coder::Coder.Text<IETF.RFC.`9562`.UUID>>?
        public var read: Bool?
        public var limit: Int64?
        public var after: String?
        public var before: String?

        public init(
            query: String? = nil,
            from: Resend.Joined<String>? = nil,
            to: Resend.Joined<String>? = nil,
            cc: Resend.Joined<String>? = nil,
            bcc: Resend.Joined<String>? = nil,
            hasAttachment: Bool? = nil,
            startDate: String? = nil,
            endDate: String? = nil,
            folders: Resend.Joined<ResendContracts.API.Inboxes.Threads.Search.Request.GetQuery.Folders>? = nil,
            labels: Resend.Joined<Coder::Coder.Text<IETF.RFC.`9562`.UUID>>? = nil,
            read: Bool? = nil,
            limit: Int64? = nil,
            after: String? = nil,
            before: String? = nil
        ) {
            self.query = query
            self.from = from
            self.to = to
            self.cc = cc
            self.bcc = bcc
            self.hasAttachment = hasAttachment
            self.startDate = startDate
            self.endDate = endDate
            self.folders = folders
            self.labels = labels
            self.read = read
            self.limit = limit
            self.after = after
            self.before = before
        }
    }
}

extension ResendContracts.API.Inboxes.Threads.Search.Request.GetQuery.Folders {
    public var description: String { rawValue }
}

extension ResendContracts.API.Inboxes.Threads.Search.Request.GetQuery {
    public enum Folders: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inbox
        case archive
        case spam
        case sent
        case trash
    }
}
