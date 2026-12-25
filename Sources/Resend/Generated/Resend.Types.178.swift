public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InboxThreadLabel: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var color: String

        public init(id: String, name: String, color: String) {
            self.id = id
            self.name = name
            self.color = color
        }
    }
}
