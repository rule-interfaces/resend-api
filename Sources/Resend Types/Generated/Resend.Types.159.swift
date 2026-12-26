public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OAuthGrant: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var clientId: String?
        public var scopes: [String]?
        public var createdAt: String?
        public var revokedAt: String?
        public var revokedReason: String?
        public var client: Resend.OAuthGrant.Client?

        public init(
            id: String? = nil,
            clientId: String? = nil,
            scopes: [String]? = nil,
            createdAt: String? = nil,
            revokedAt: String? = nil,
            revokedReason: String? = nil,
            client: Resend.OAuthGrant.Client? = nil
        ) {
            self.id = id
            self.clientId = clientId
            self.scopes = scopes
            self.createdAt = createdAt
            self.revokedAt = revokedAt
            self.revokedReason = revokedReason
            self.client = client
        }
    }
}

extension Resend.OAuthGrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Client: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var logoUri: String?

        public init(name: String? = nil, logoUri: String? = nil) {
            self.name = name
            self.logoUri = logoUri
        }
    }
}
