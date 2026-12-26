public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListContactsResponseSuccess: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var hasMore: Bool?
        public var data: [Resend.ListContactsResponseSuccess.Data]?

        public init(object: String? = nil, hasMore: Bool? = nil, data: [Resend.ListContactsResponseSuccess.Data]? = nil) {
            self.object = object
            self.hasMore = hasMore
            self.data = data
        }
    }
}

extension Resend.ListContactsResponseSuccess {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var email: String?
        public var firstName: String?
        public var lastName: String?
        public var createdAt: String?
        public var unsubscribed: Bool?

        public init(id: String? = nil, email: String? = nil, firstName: String? = nil, lastName: String? = nil, createdAt: String? = nil, unsubscribed: Bool? = nil) {
            self.id = id
            self.email = email
            self.firstName = firstName
            self.lastName = lastName
            self.createdAt = createdAt
            self.unsubscribed = unsubscribed
        }
    }
}
