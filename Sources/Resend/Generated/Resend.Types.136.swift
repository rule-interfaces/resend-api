public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListInboxThreadsResponseSuccess: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var hasMore: Bool
        public var data: [Resend.InboxThread]

        public init(object: String, hasMore: Bool, data: [Resend.InboxThread]) {
            self.object = object
            self.hasMore = hasMore
            self.data = data
        }
    }
}
