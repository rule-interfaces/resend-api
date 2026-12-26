public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListTemplatesResponseSuccess: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var data: [Resend.TemplateListItem]?
        public var hasMore: Bool?

        public init(object: String? = nil, data: [Resend.TemplateListItem]? = nil, hasMore: Bool? = nil) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
        }
    }
}
