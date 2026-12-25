public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Resend.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Audiences: Audiences.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Resend.Failure) -> Resend.ListAudiencesResponseSuccess
            func create(_ request: Resend.API.Audiences.Request.Create) async throws(Resend.Failure) -> Resend.CreateAudienceResponseSuccess
            func get(id: String) async throws(Resend.Failure) -> Resend.GetAudienceResponseSuccess
            func delete(id: String) async throws(Resend.Failure) -> Resend.RemoveAudienceResponseSuccess
        }
    }
}

extension Resend.API.Audiences: HTTP.Interface {}

extension Resend.API.Audiences.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "audiences"
    }
}

extension Resend.API.Audiences.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "audiences"
        HTTP.Body.json(Resend.API.Audiences.Request.Create.self)
    }
}

extension Resend.API.Audiences.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "audiences"
        \.id
    }
}

extension Resend.API.Audiences.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "audiences"
        \.id
    }
}

extension Resend.API.Audiences {
    public enum Request {}
}

extension Resend.API.Audiences.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}
