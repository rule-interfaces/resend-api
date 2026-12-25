public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListInboxesResponseSuccess: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var hasMore: Bool
        public var data: [Resend.ListInboxesResponseSuccess.Data]

        public init(object: String, hasMore: Bool, data: [Resend.ListInboxesResponseSuccess.Data]) {
            self.object = object
            self.hasMore = hasMore
            self.data = data
        }
    }
}

extension Resend.ListInboxesResponseSuccess {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var emailAddress: String
        public var unread: Int64
        public var createdAt: String
        public var updatedAt: String
        public var name: String?
        public var fromName: String?
        public var lastReceived: String?

        public init(id: String, emailAddress: String, unread: Int64, createdAt: String, updatedAt: String, name: String? = nil, fromName: String? = nil, lastReceived: String? = nil) {
            self.id = id
            self.emailAddress = emailAddress
            self.unread = unread
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.name = name
            self.fromName = fromName
            self.lastReceived = lastReceived
        }
    }
}
