public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Resend_Types

extension ResendContracts.API.Domains {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Claim: Claim.Interface, Sendable {
        public protocol Interface {
            var verify: ResendContracts.API.Domains.Claim.Verify { get }
            func create(_ request: ResendContracts.API.Domains.Claim.Request.Create) async throws(Resend.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Resend.DomainClaim>
            func get(domainId: String) async throws(Resend.Failure) -> Resend.DomainClaim
        }
    }
}

extension ResendContracts.API.Domains.Claim: HTTP.Interface {}

extension ResendContracts.API.Domains.Claim.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "domains/claim"
        HTTP.Body.json(ResendContracts.API.Domains.Claim.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Resend.DomainClaim.Codec>>, Resend.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Resend.DomainClaim.coder)), or: Resend.Failure.refusal)
    }
}

extension ResendContracts.API.Domains.Claim.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "domains"
        \.domainId
        "claim"
    }
}

extension ResendContracts.API.Domains.Claim {
    public enum Request {}
}

extension ResendContracts.API.Domains.Claim.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var region: ResendContracts.API.Domains.Claim.Request.Create.Region?
        public var customReturnPath: String?
        public var openTracking: Bool?
        public var clickTracking: Bool?
        public var trackingSubdomain: String?

        public init(
            name: String,
            region: ResendContracts.API.Domains.Claim.Request.Create.Region? = nil,
            customReturnPath: String? = nil,
            openTracking: Bool? = nil,
            clickTracking: Bool? = nil,
            trackingSubdomain: String? = nil
        ) {
            self.name = name
            self.region = region
            self.customReturnPath = customReturnPath
            self.openTracking = openTracking
            self.clickTracking = clickTracking
            self.trackingSubdomain = trackingSubdomain
        }
    }
}

extension ResendContracts.API.Domains.Claim.Request.Create.Region {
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

extension ResendContracts.API.Domains.Claim.Request.Create {
    public enum Region: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case usEastminusOne
        case euWestminusOne
        case saEastminusOne
        case apNortheastminusOne
        case other(String)
    }
}
