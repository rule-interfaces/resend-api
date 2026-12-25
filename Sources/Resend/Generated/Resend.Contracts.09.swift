public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Resend.API.Domains {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Claim: Claim.Interface, Sendable {
        public protocol Interface {
            var verify: Resend.API.Domains.Claim.Verify { get }
            func create(_ request: Resend.API.Domains.Claim.Request.Create) async throws(Resend.Failure) -> Resend.DomainClaim
            func get(domainId: String) async throws(Resend.Failure) -> Resend.DomainClaim
        }
    }
}

extension Resend.API.Domains.Claim: HTTP.Interface {}

extension Resend.API.Domains.Claim.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "domains/claim"
        HTTP.Body.json(Resend.API.Domains.Claim.Request.Create.self)
    }
}

extension Resend.API.Domains.Claim.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "domains"
        \.domainId
        "claim"
    }
}

extension Resend.API.Domains.Claim {
    public enum Request {}
}

extension Resend.API.Domains.Claim.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var region: Resend.API.Domains.Claim.Request.Create.Region?
        public var customReturnPath: String?
        public var openTracking: Bool?
        public var clickTracking: Bool?
        public var trackingSubdomain: String?

        public init(
            name: String,
            region: Resend.API.Domains.Claim.Request.Create.Region? = nil,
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

extension Resend.API.Domains.Claim.Request.Create {
    public enum Region: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case usEastminusOne
        case euWestminusOne
        case saEastminusOne
        case apNortheastminusOne
        case other(String)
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
        public var rawValue: String {
            switch self {
            case .usEastminusOne: "us-east-1"
            case .euWestminusOne: "eu-west-1"
            case .saEastminusOne: "sa-east-1"
            case .apNortheastminusOne: "ap-northeast-1"
            case .other(let value): value
            }
        }
    }
}
