public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListAudiencesResponseSuccess: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var data: [Resend.ListAudiencesResponseSuccess.Data]?

        public init(object: String? = nil, data: [Resend.ListAudiencesResponseSuccess.Data]? = nil) {
            self.object = object
            self.data = data
        }
    }
}

extension Resend.ListAudiencesResponseSuccess {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var createdAt: String?

        public init(id: String? = nil, name: String? = nil, createdAt: String? = nil) {
            self.id = id
            self.name = name
            self.createdAt = createdAt
        }
    }
}
