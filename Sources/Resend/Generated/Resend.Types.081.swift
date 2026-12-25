public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSegmentResponseSuccess: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var object: String?
        public var name: String?
        public var audienceId: String?
        public var filter: JSON?
        public var createdAt: String?

        public init(id: String? = nil, object: String? = nil, name: String? = nil, audienceId: String? = nil, filter: JSON? = nil, createdAt: String? = nil) {
            self.id = id
            self.object = object
            self.name = name
            self.audienceId = audienceId
            self.filter = filter
            self.createdAt = createdAt
        }
    }
}
