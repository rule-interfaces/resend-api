public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListBroadcastClickedLinksResponseSuccess: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var hasMore: Bool?
        public var data: [Resend.ListBroadcastClickedLinksResponseSuccess.Data]?

        public init(object: String? = nil, hasMore: Bool? = nil, data: [Resend.ListBroadcastClickedLinksResponseSuccess.Data]? = nil) {
            self.object = object
            self.hasMore = hasMore
            self.data = data
        }
    }
}

extension Resend.ListBroadcastClickedLinksResponseSuccess {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var url: String?
        public var clicks: Int64?
        public var uniqueClicks: Int64?

        public init(id: String? = nil, url: String? = nil, clicks: Int64? = nil, uniqueClicks: Int64? = nil) {
            self.id = id
            self.url = url
            self.clicks = clicks
            self.uniqueClicks = uniqueClicks
        }
    }
}
