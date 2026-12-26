public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAudienceResponseSuccess: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var object: String?
        public var name: String?

        public init(id: String? = nil, object: String? = nil, name: String? = nil) {
            self.id = id
            self.object = object
            self.name = name
        }
    }
}
