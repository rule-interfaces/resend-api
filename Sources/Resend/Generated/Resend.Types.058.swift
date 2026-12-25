public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveContactResponseSuccess: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var contact: String?
        public var deleted: Bool?

        public init(object: String? = nil, contact: String? = nil, deleted: Bool? = nil) {
            self.object = object
            self.contact = contact
            self.deleted = deleted
        }
    }
}
