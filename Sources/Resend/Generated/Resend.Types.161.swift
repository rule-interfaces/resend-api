public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityCheckOAuthGrantFinding: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var id: String
        public var name: String

        public init(object: String, id: String, name: String) {
            self.object = object
            self.id = id
            self.name = name
        }
    }
}
