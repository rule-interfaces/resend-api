public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListSecurityCheckFindingsResponse: Hashable, Sendable, JSON.Coded {
        public let object: Resend.ListSecurityCheckFindingsResponse.Object
        public let hasMore: Resend.ListSecurityCheckFindingsResponse.HasMore
        public var data: [Resend.ListSecurityCheckFindingsResponse.Data]

        public init(data: [Resend.ListSecurityCheckFindingsResponse.Data]) {
            self.data = data
            self.object = .list
            self.hasMore = .`false`
        }

        private init(object: Resend.ListSecurityCheckFindingsResponse.Object, hasMore: Resend.ListSecurityCheckFindingsResponse.HasMore, data: [Resend.ListSecurityCheckFindingsResponse.Data]) {
            self.object = object
            self.hasMore = hasMore
            self.data = data
        }
    }
}

extension Resend.ListSecurityCheckFindingsResponse.Object {
    public var description: String { rawValue }
}

extension Resend.ListSecurityCheckFindingsResponse.HasMore {
    public static var coder: Resend.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(false) else { throw .typeMismatch(expected: "false", got: "another value") }
                return .`false`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(false) }
        )
    }
}

extension Resend.ListSecurityCheckFindingsResponse.Data {
    public static var coder: Resend.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["object"] == .string("api_key") { return .apiKey(try Resend.SecurityCheckApiKeyFinding.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("oauth_grant") { return .oauthGrant(try Resend.SecurityCheckOAuthGrantFinding.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("sdk_version") { return .sdkVersion(try Resend.SecurityCheckSdkVersionFinding.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .apiKey(let value): try Resend.SecurityCheckApiKeyFinding.coder.json(value)
                case .oauthGrant(let value): try Resend.SecurityCheckOAuthGrantFinding.coder.json(value)
                case .sdkVersion(let value): try Resend.SecurityCheckSdkVersionFinding.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Resend.ListSecurityCheckFindingsResponse {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension Resend.ListSecurityCheckFindingsResponse {
    public enum HasMore: Hashable, Sendable, JSON.Coded {
        case `false`
    }
}

extension Resend.ListSecurityCheckFindingsResponse {
    public enum Data: Hashable, Sendable, JSON.Coded {
        indirect case apiKey(Resend.SecurityCheckApiKeyFinding)
        indirect case oauthGrant(Resend.SecurityCheckOAuthGrantFinding)
        indirect case sdkVersion(Resend.SecurityCheckSdkVersionFinding)
        case other(JSON)
    }
}
