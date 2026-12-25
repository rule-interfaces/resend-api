public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateSegmentResponseSuccess: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var object: String?

        public init(id: String? = nil, name: String? = nil, object: String? = nil) {
            self.id = id
            self.name = name
            self.object = object
        }
    }
}
