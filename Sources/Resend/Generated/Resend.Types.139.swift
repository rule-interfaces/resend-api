public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveInboxThreadResponseSuccess: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var id: String
        public var deleted: Bool

        public init(object: String, id: String, deleted: Bool) {
            self.object = object
            self.id = id
            self.deleted = deleted
        }
    }
}
