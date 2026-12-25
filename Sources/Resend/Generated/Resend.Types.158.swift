public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiKey: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var createdAt: String?
        public var lastUsedAt: String?

        public init(id: String? = nil, name: String? = nil, createdAt: String? = nil, lastUsedAt: String? = nil) {
            self.id = id
            self.name = name
            self.createdAt = createdAt
            self.lastUsedAt = lastUsedAt
        }
    }
}
