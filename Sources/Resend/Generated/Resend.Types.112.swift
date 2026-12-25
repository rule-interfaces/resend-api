public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Event: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var id: String?
        public var name: String?
        public var schema: JSON?
        public var createdAt: String?
        public var updatedAt: String?

        public init(object: String? = nil, id: String? = nil, name: String? = nil, schema: JSON? = nil, createdAt: String? = nil, updatedAt: String? = nil) {
            self.object = object
            self.id = id
            self.name = name
            self.schema = schema
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}
