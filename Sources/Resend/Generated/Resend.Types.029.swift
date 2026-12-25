public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RevokeOAuthGrantResponse: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var id: String?
        public var revokedAt: String?
        public var revokedReason: String?

        public init(object: String? = nil, id: String? = nil, revokedAt: String? = nil, revokedReason: String? = nil) {
            self.object = object
            self.id = id
            self.revokedAt = revokedAt
            self.revokedReason = revokedReason
        }
    }
}
