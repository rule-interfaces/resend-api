public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendEventResponse: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var event: String?

        public init(object: String? = nil, event: String? = nil) {
            self.object = object
            self.event = event
        }
    }
}
