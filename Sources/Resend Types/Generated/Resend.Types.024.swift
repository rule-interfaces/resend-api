public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListApiKeysResponse: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var hasMore: Bool?
        public var data: [Resend.ApiKey]?

        public init(object: String? = nil, hasMore: Bool? = nil, data: [Resend.ApiKey]? = nil) {
            self.object = object
            self.hasMore = hasMore
            self.data = data
        }
    }
}
