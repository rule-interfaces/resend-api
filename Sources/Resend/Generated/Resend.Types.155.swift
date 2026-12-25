public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DomainClaimRecord: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var name: String?
        public var value: String?
        public var ttl: String?

        public init(type: String? = nil, name: String? = nil, value: String? = nil, ttl: String? = nil) {
            self.type = type
            self.name = name
            self.value = value
            self.ttl = ttl
        }
    }
}
