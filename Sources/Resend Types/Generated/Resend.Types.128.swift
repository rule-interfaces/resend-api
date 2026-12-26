public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchInboxThreadsResponseSuccess: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var hasMore: Bool
        public var data: [Resend.InboxThreadSearchResult]

        public init(object: String, hasMore: Bool, data: [Resend.InboxThreadSearchResult]) {
            self.object = object
            self.hasMore = hasMore
            self.data = data
        }
    }
}
