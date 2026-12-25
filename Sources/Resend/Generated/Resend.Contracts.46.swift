public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Resend.API.Inboxes {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Labels: Labels.Interface, Sendable {
        public protocol Interface {
            func get(inboxId: String) async throws(Resend.Failure) -> Resend.ListInboxLabelsResponseSuccess
            func create(inboxId: String, _ request: Resend.API.Inboxes.Labels.Request.Create) async throws(Resend.Failure) -> Resend.CreateInboxLabelResponseSuccess
            func update(inboxId: String, labelId: String, _ request: Resend.API.Inboxes.Labels.Request.Update) async throws(Resend.Failure) -> Resend.UpdateInboxLabelResponseSuccess
            func delete(inboxId: String, labelId: String) async throws(Resend.Failure) -> Resend.RemoveInboxLabelResponseSuccess
        }
    }
}

extension Resend.API.Inboxes.Labels: HTTP.Interface {}

extension Resend.API.Inboxes.Labels.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "inboxes"
        \.inboxId
        "labels"
    }
}

extension Resend.API.Inboxes.Labels.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "inboxes"
        \.inboxId
        "labels"
        HTTP.Body.json(Resend.API.Inboxes.Labels.Request.Create.self)
    }
}

extension Resend.API.Inboxes.Labels.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "inboxes"
        \.inboxId
        "labels"
        \.labelId
        HTTP.Body.json(Resend.API.Inboxes.Labels.Request.Update.self)
    }
}

extension Resend.API.Inboxes.Labels.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "inboxes"
        \.inboxId
        "labels"
        \.labelId
    }
}

extension Resend.API.Inboxes.Labels {
    public enum Request {}
}

extension Resend.API.Inboxes.Labels.Request {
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

extension Resend.API.Inboxes.Labels.Request {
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
