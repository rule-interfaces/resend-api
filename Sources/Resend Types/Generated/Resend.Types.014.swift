public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShareEmailResponse: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var id: String?
        public var url: String?

        public init(object: String? = nil, id: String? = nil, url: String? = nil) {
            self.object = object
            self.id = id
            self.url = url
        }
    }
}
