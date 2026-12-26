public import Coder
import Form_IETF_RFC_4122
public import HTTP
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

extension ResendContracts.API.Inboxes.Threads {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Labels: Labels.Interface, Sendable {
        public protocol Interface {
            func create(
                inboxId: String,
                threadId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: ResendContracts.API.Inboxes.Threads.Labels.Request.Create
            ) async throws(Resend.Failure) -> Resend.AddInboxThreadLabelsResponseSuccess
            func replace(
                inboxId: String,
                threadId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: ResendContracts.API.Inboxes.Threads.Labels.Request.Replace
            ) async throws(Resend.Failure) -> Resend.SetInboxThreadLabelsResponseSuccess
            func delete(
                inboxId: String,
                threadId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                labelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Resend.Failure) -> Resend.RemoveInboxThreadLabelResponseSuccess
        }
    }
}

extension ResendContracts.API.Inboxes.Threads.Labels: HTTP.Interface {}

extension ResendContracts.API.Inboxes.Threads.Labels.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "inboxes"
        \.inboxId
        "threads"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "labels"
        HTTP.Body.json(ResendContracts.API.Inboxes.Threads.Labels.Request.Create.self)
    }
}

extension ResendContracts.API.Inboxes.Threads.Labels.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "inboxes"
        \.inboxId
        "threads"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "labels"
        HTTP.Body.json(ResendContracts.API.Inboxes.Threads.Labels.Request.Replace.self)
    }
}

extension ResendContracts.API.Inboxes.Threads.Labels.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "inboxes"
        \.inboxId
        "threads"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "labels"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension ResendContracts.API.Inboxes.Threads.Labels {
    public enum Request {}
}

extension ResendContracts.API.Inboxes.Threads.Labels.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var labels: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]

        public init(labels: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]) {
            self.labels = labels
        }
    }
}

extension ResendContracts.API.Inboxes.Threads.Labels.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var labels: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]

        public init(labels: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]) {
            self.labels = labels
        }
    }
}
