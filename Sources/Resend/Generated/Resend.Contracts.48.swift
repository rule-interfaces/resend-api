public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Resend.API.Inboxes.Threads {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Labels: Labels.Interface, Sendable {
        public protocol Interface {
            func create(inboxId: String, threadId: String, _ request: Resend.API.Inboxes.Threads.Labels.Request.Create) async throws(Resend.Failure) -> Resend.AddInboxThreadLabelsResponseSuccess
            func replace(inboxId: String, threadId: String, _ request: Resend.API.Inboxes.Threads.Labels.Request.Replace) async throws(Resend.Failure) -> Resend.SetInboxThreadLabelsResponseSuccess
            func delete(inboxId: String, threadId: String, labelId: String) async throws(Resend.Failure) -> Resend.RemoveInboxThreadLabelResponseSuccess
        }
    }
}

extension Resend.API.Inboxes.Threads.Labels: HTTP.Interface {}

extension Resend.API.Inboxes.Threads.Labels.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "inboxes"
        \.inboxId
        "threads"
        \.threadId
        "labels"
        HTTP.Body.json(Resend.API.Inboxes.Threads.Labels.Request.Create.self)
    }
}

extension Resend.API.Inboxes.Threads.Labels.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "inboxes"
        \.inboxId
        "threads"
        \.threadId
        "labels"
        HTTP.Body.json(Resend.API.Inboxes.Threads.Labels.Request.Replace.self)
    }
}

extension Resend.API.Inboxes.Threads.Labels.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "inboxes"
        \.inboxId
        "threads"
        \.threadId
        "labels"
        \.labelId
    }
}

extension Resend.API.Inboxes.Threads.Labels {
    public enum Request {}
}

extension Resend.API.Inboxes.Threads.Labels.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var labels: [String]

        public init(labels: [String]) {
            self.labels = labels
        }
    }
}

extension Resend.API.Inboxes.Threads.Labels.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var labels: [String]

        public init(labels: [String]) {
            self.labels = labels
        }
    }
}
