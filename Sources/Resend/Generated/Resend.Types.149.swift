public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetInboxResponseSuccess: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var id: String
        public var name: String
        public var emailAddress: String
        public var domainId: String
        public var unread: Int64
        public var drafts: Int64
        public var createdAt: String
        public var updatedAt: String
        public var receivingAddress: String?
        public var fromName: String?
        public var lastReceived: String?

        public init(
            object: String,
            id: String,
            name: String,
            emailAddress: String,
            domainId: String,
            unread: Int64,
            drafts: Int64,
            createdAt: String,
            updatedAt: String,
            receivingAddress: String? = nil,
            fromName: String? = nil,
            lastReceived: String? = nil
        ) {
            self.object = object
            self.id = id
            self.name = name
            self.emailAddress = emailAddress
            self.domainId = domainId
            self.unread = unread
            self.drafts = drafts
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.receivingAddress = receivingAddress
            self.fromName = fromName
            self.lastReceived = lastReceived
        }
    }
}
