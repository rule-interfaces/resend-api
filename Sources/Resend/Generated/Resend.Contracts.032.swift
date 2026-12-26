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
public import Resend_Types

extension ResendContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Segments: Segments.Interface, Sendable {
        public protocol Interface {
            var contacts: ResendContracts.API.Segments.Contacts { get }
            func get(_ query: ResendContracts.API.Segments.Request.GetQuery) async throws(Resend.Failure) -> Resend.ListSegmentsResponseSuccess
            func create(_ request: ResendContracts.API.Segments.Request.Create) async throws(Resend.Failure) -> Resend.CreateSegmentResponseSuccess
            func get(id: String) async throws(Resend.Failure) -> Resend.GetSegmentResponseSuccess
            func update(id: String, _ request: ResendContracts.API.Segments.Request.Update) async throws(Resend.Failure) -> Resend.UpdateSegmentResponseSuccess
            func delete(id: String) async throws(Resend.Failure) -> Resend.RemoveSegmentResponseSuccess
        }
    }
}

extension ResendContracts.API.Segments: HTTP.Interface {}

extension ResendContracts.API.Segments.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "segments"
        HTTP.Query.form(ResendContracts.API.Segments.Request.GetQuery.self)
    }
}

extension ResendContracts.API.Segments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "segments"
        HTTP.Body.json(ResendContracts.API.Segments.Request.Create.self)
    }
}

extension ResendContracts.API.Segments.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "segments"
        \.id
    }
}

extension ResendContracts.API.Segments.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "segments"
        \.id
        HTTP.Body.json(ResendContracts.API.Segments.Request.Update.self)
    }
}

extension ResendContracts.API.Segments.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "segments"
        \.id
    }
}

extension ResendContracts.API.Segments {
    public enum Request {}
}

extension ResendContracts.API.Segments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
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

extension ResendContracts.API.Segments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var audienceId: String?
        public var filter: JSON?

        public init(name: String, audienceId: String? = nil, filter: JSON? = nil) {
            self.name = name
            self.audienceId = audienceId
            self.filter = filter
        }
    }
}

extension ResendContracts.API.Segments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}
