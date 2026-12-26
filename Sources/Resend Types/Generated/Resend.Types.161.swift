public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityCheckOAuthGrantFinding: Hashable, Sendable, JSON.Coded {
        public let object: Resend.SecurityCheckOAuthGrantFinding.Object
        public var id: String
        public var name: String

        public init(id: String, name: String) {
            self.id = id
            self.name = name
            self.object = .oauthGrant
        }

        private init(object: Resend.SecurityCheckOAuthGrantFinding.Object, id: String, name: String) {
            self.object = object
            self.id = id
            self.name = name
        }
    }
}

extension Resend.SecurityCheckOAuthGrantFinding.Object {
    public var description: String { rawValue }
}

extension Resend.SecurityCheckOAuthGrantFinding {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oauthGrant = "oauth_grant"
    }
}
