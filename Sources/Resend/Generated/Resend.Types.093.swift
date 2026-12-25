public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveContactPropertyResponseSuccess: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var object: String?
        public var deleted: Bool?

        public init(id: String? = nil, object: String? = nil, deleted: Bool? = nil) {
            self.id = id
            self.object = object
            self.deleted = deleted
        }
    }
}
