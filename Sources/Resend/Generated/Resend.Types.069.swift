public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RotateWebhookSigningSecretResponse: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var id: String?
        public var signingSecret: String?

        public init(object: String? = nil, id: String? = nil, signingSecret: String? = nil) {
            self.object = object
            self.id = id
            self.signingSecret = signingSecret
        }
    }
}
