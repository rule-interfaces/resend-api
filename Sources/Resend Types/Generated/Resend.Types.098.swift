public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CancelAutomationRunResponse: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var id: String?
        public var status: String?

        public init(object: String? = nil, id: String? = nil, status: String? = nil) {
            self.object = object
            self.id = id
            self.status = status
        }
    }
}
