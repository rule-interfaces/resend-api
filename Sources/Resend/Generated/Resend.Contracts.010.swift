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
    public struct Domains: Domains.Interface, Sendable {
        public protocol Interface {
            var connectLink: ResendContracts.API.Domains.ConnectLink { get }
            var claim: ResendContracts.API.Domains.Claim { get }
            func get(_ query: ResendContracts.API.Domains.Request.GetQuery) async throws(Resend.Failure) -> Resend.ListDomainsResponse
            func create(_ request: ResendContracts.API.Domains.Request.Create) async throws(Resend.Failure) -> Resend.CreateDomainResponse
            func get(domainId: String) async throws(Resend.Failure) -> Resend.Domain
            func update(domainId: String, _ request: ResendContracts.API.Domains.Request.Update) async throws(Resend.Failure) -> Resend.UpdateDomainResponseSuccess
            func delete(domainId: String) async throws(Resend.Failure) -> Resend.DeleteDomainResponse
            func verify(domainId: String, _ request: ResendContracts.API.Domains.Request.Verify) async throws(Resend.Failure) -> Resend.VerifyDomainResponse
            func forge(domainId: String, _ request: ResendContracts.API.Domains.Request.Forge) async throws(Resend.Failure) -> Resend.Domain
        }
    }
}

extension ResendContracts.API.Domains: HTTP.Interface {}

extension ResendContracts.API.Domains.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "domains"
        HTTP.Query.form(ResendContracts.API.Domains.Request.GetQuery.self)
    }
}

extension ResendContracts.API.Domains.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "domains"
        HTTP.Body.json(ResendContracts.API.Domains.Request.Create.self)
    }
}

extension ResendContracts.API.Domains.GetDomainId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "domains"
        \.domainId
    }
}

extension ResendContracts.API.Domains.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "domains"
        \.domainId
        HTTP.Body.json(ResendContracts.API.Domains.Request.Update.self)
    }
}

extension ResendContracts.API.Domains.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "domains"
        \.domainId
    }
}

extension ResendContracts.API.Domains.Verify: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "domains"
        \.domainId
        "verify"
        HTTP.Body.json(ResendContracts.API.Domains.Request.Verify.self)
    }
}

extension ResendContracts.API.Domains.Forge: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "domains"
        \.domainId
        "forge"
        HTTP.Body.json(ResendContracts.API.Domains.Request.Forge.self)
    }
}

extension ResendContracts.API.Domains {
    public enum Request {}
}

extension ResendContracts.API.Domains.Request {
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

extension ResendContracts.API.Domains.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var region: ResendContracts.API.Domains.Request.Create.Region?
        public var customReturnPath: String?
        public var openTracking: Bool?
        public var clickTracking: Bool?
        public var tls: ResendContracts.API.Domains.Request.Create.Tls?
        public var capabilities: Resend.DomainCapabilities?
        public var trackingSubdomain: String?

        public init(
            name: String,
            region: ResendContracts.API.Domains.Request.Create.Region? = nil,
            customReturnPath: String? = nil,
            openTracking: Bool? = nil,
            clickTracking: Bool? = nil,
            tls: ResendContracts.API.Domains.Request.Create.Tls? = nil,
            capabilities: Resend.DomainCapabilities? = nil,
            trackingSubdomain: String? = nil
        ) {
            self.name = name
            self.region = region
            self.customReturnPath = customReturnPath
            self.openTracking = openTracking
            self.clickTracking = clickTracking
            self.tls = tls
            self.capabilities = capabilities
            self.trackingSubdomain = trackingSubdomain
        }
    }
}

extension ResendContracts.API.Domains.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var openTracking: Bool?
        public var clickTracking: Bool?
        public var tls: ResendContracts.API.Domains.Request.Update.Tls?
        public var capabilities: Resend.DomainCapabilities?
        public var trackingSubdomain: String?

        public init(
            openTracking: Bool? = nil,
            clickTracking: Bool? = nil,
            tls: ResendContracts.API.Domains.Request.Update.Tls? = nil,
            capabilities: Resend.DomainCapabilities? = nil,
            trackingSubdomain: String? = nil
        ) {
            self.openTracking = openTracking
            self.clickTracking = clickTracking
            self.tls = tls
            self.capabilities = capabilities
            self.trackingSubdomain = trackingSubdomain
        }
    }
}

extension ResendContracts.API.Domains.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Verify: Hashable, Sendable, JSON.Coded {
        public var scope: [String]?

        public init(scope: [String]? = nil) {
            self.scope = scope
        }
    }
}

extension ResendContracts.API.Domains.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Forge: Hashable, Sendable, JSON.Coded {
        public var customReturnPath: String?

        public init(customReturnPath: String? = nil) {
            self.customReturnPath = customReturnPath
        }
    }
}

extension ResendContracts.API.Domains.Request.Create.Region {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "us-east-1": .usEastminusOne
            case "eu-west-1": .euWestminusOne
            case "sa-east-1": .saEastminusOne
            case "ap-northeast-1": .apNortheastminusOne
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .usEastminusOne: "us-east-1"
        case .euWestminusOne: "eu-west-1"
        case .saEastminusOne: "sa-east-1"
        case .apNortheastminusOne: "ap-northeast-1"
        case .other(let value): value
        }
    }
}

extension ResendContracts.API.Domains.Request.Create.Tls {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "opportunistic": .opportunistic
            case "enforced": .enforced
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .opportunistic: "opportunistic"
        case .enforced: "enforced"
        case .other(let value): value
        }
    }
}

extension ResendContracts.API.Domains.Request.Create {
    public enum Region: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case usEastminusOne
        case euWestminusOne
        case saEastminusOne
        case apNortheastminusOne
        case other(String)
    }
}

extension ResendContracts.API.Domains.Request.Create {
    public enum Tls: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case opportunistic
        case enforced
        case other(String)
    }
}

extension ResendContracts.API.Domains.Request.Update.Tls {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "opportunistic": .opportunistic
            case "enforced": .enforced
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .opportunistic: "opportunistic"
        case .enforced: "enforced"
        case .other(let value): value
        }
    }
}

extension ResendContracts.API.Domains.Request.Update {
    public enum Tls: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case opportunistic
        case enforced
        case other(String)
    }
}
