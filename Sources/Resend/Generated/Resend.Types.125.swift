public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateInboxLabelResponseSuccess: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var id: String

        public init(object: String, id: String) {
            self.object = object
            self.id = id
        }
    }
}
