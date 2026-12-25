public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetBroadcastResponseSuccess: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var id: String?
        public var name: String?
        public var audienceId: String?
        public var segmentId: String?
        public var from: String?
        public var subject: String?
        public var replyTo: [String]?
        public var previewText: String?
        public var status: String?
        public var createdAt: String?
        public var scheduledAt: String?
        public var sentAt: String?
        public var text: String?
        public var html: String?
        public var topicId: String?

        public init(
            object: String? = nil,
            id: String? = nil,
            name: String? = nil,
            audienceId: String? = nil,
            segmentId: String? = nil,
            from: String? = nil,
            subject: String? = nil,
            replyTo: [String]? = nil,
            previewText: String? = nil,
            status: String? = nil,
            createdAt: String? = nil,
            scheduledAt: String? = nil,
            sentAt: String? = nil,
            text: String? = nil,
            html: String? = nil,
            topicId: String? = nil
        ) {
            self.object = object
            self.id = id
            self.name = name
            self.audienceId = audienceId
            self.segmentId = segmentId
            self.from = from
            self.subject = subject
            self.replyTo = replyTo
            self.previewText = previewText
            self.status = status
            self.createdAt = createdAt
            self.scheduledAt = scheduledAt
            self.sentAt = sentAt
            self.text = text
            self.html = html
            self.topicId = topicId
        }
    }
}
