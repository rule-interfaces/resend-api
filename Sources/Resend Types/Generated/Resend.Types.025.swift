public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateApiKeyResponse: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var id: String?
        public var token: String?

        public init(object: String? = nil, id: String? = nil, token: String? = nil) {
            self.object = object
            self.id = id
            self.token = token
        }
    }
}
