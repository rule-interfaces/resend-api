public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListSecurityChecksResponse: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var hasMore: Bool
        public var data: [Resend.SecurityCheck]

        public init(object: String, hasMore: Bool, data: [Resend.SecurityCheck]) {
            self.object = object
            self.hasMore = hasMore
            self.data = data
        }
    }
}
