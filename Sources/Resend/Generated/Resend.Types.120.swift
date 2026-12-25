public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveSuppressionResponseSuccess: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var id: String?
        public var deleted: Bool?

        public init(object: String? = nil, id: String? = nil, deleted: Bool? = nil) {
            self.object = object
            self.id = id
            self.deleted = deleted
        }
    }
}
