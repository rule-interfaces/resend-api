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

extension ResendContracts.API.Inboxes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Labels: Labels.Interface, Sendable {
        public protocol Interface {
            func get(inboxId: String) async throws(Resend.Failure) -> Resend.ListInboxLabelsResponseSuccess
            func create(inboxId: String, _ request: ResendContracts.API.Inboxes.Labels.Request.Create) async throws(Resend.Failure) -> Resend.CreateInboxLabelResponseSuccess
            func update(
                inboxId: String,
                labelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: ResendContracts.API.Inboxes.Labels.Request.Update
            ) async throws(Resend.Failure) -> Resend.UpdateInboxLabelResponseSuccess
            func delete(inboxId: String, labelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Resend.Failure) -> Resend.RemoveInboxLabelResponseSuccess
        }
    }
}

extension ResendContracts.API.Inboxes.Labels: HTTP.Interface {}

extension ResendContracts.API.Inboxes.Labels.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "inboxes"
        \.inboxId
        "labels"
    }
}

extension ResendContracts.API.Inboxes.Labels.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "inboxes"
        \.inboxId
        "labels"
        HTTP.Body.json(ResendContracts.API.Inboxes.Labels.Request.Create.self)
    }
}

extension ResendContracts.API.Inboxes.Labels.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "inboxes"
        \.inboxId
        "labels"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(ResendContracts.API.Inboxes.Labels.Request.Update.self)
    }
}

extension ResendContracts.API.Inboxes.Labels.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "inboxes"
        \.inboxId
        "labels"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension ResendContracts.API.Inboxes.Labels {
    public enum Request {}
}

extension ResendContracts.API.Inboxes.Labels.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var color: String?

        public init(name: String, color: String? = nil) {
            self.name = name
            self.color = color
        }
    }
}

extension ResendContracts.API.Inboxes.Labels.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var color: String?

        public init(name: String? = nil, color: String? = nil) {
            self.name = name
            self.color = color
        }
    }
}
