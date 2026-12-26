public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListBroadcastsResponseSuccess: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var hasMore: Bool?
        public var data: [Resend.ListBroadcastsResponseSuccess.Data]?

        public init(object: String? = nil, hasMore: Bool? = nil, data: [Resend.ListBroadcastsResponseSuccess.Data]? = nil) {
            self.object = object
            self.hasMore = hasMore
            self.data = data
        }
    }
}

extension Resend.ListBroadcastsResponseSuccess {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var audienceId: String?
        public var segmentId: String?
        public var status: String?
        public var createdAt: String?
        public var scheduledAt: String?
        public var sentAt: String?

        public init(
            id: String? = nil,
            name: String? = nil,
            audienceId: String? = nil,
            segmentId: String? = nil,
            status: String? = nil,
            createdAt: String? = nil,
            scheduledAt: String? = nil,
            sentAt: String? = nil
        ) {
            self.id = id
            self.name = name
            self.audienceId = audienceId
            self.segmentId = segmentId
            self.status = status
            self.createdAt = createdAt
            self.scheduledAt = scheduledAt
            self.sentAt = sentAt
        }
    }
}
