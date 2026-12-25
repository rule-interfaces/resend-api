public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListInboxDraftsResponseSuccess: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var hasMore: Bool
        public var data: [Resend.InboxDraftListItem]

        public init(object: String, hasMore: Bool, data: [Resend.InboxDraftListItem]) {
            self.object = object
            self.hasMore = hasMore
            self.data = data
        }
    }
}
