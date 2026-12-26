public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Resend_Types

extension ResendContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Audiences: Audiences.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Resend.Failure) -> Resend.ListAudiencesResponseSuccess
            func create(_ request: ResendContracts.API.Audiences.Request.Create) async throws(Resend.Failure) -> Resend.CreateAudienceResponseSuccess
            func get(id: String) async throws(Resend.Failure) -> Resend.GetAudienceResponseSuccess
            func delete(id: String) async throws(Resend.Failure) -> Resend.RemoveAudienceResponseSuccess
        }
    }
}

extension ResendContracts.API.Audiences: HTTP.Interface {}

extension ResendContracts.API.Audiences.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "audiences"
    }
}

extension ResendContracts.API.Audiences.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "audiences"
        HTTP.Body.json(ResendContracts.API.Audiences.Request.Create.self)
    }
}

extension ResendContracts.API.Audiences.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "audiences"
        \.id
    }
}

extension ResendContracts.API.Audiences.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "audiences"
        \.id
    }
}

extension ResendContracts.API.Audiences {
    public enum Request {}
}

extension ResendContracts.API.Audiences.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}
