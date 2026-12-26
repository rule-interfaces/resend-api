public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RotateWebhookSigningSecretResponse: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var signingSecret: String?

        public init(object: String? = nil, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, signingSecret: String? = nil) {
            self.object = object
            self.id = id
            self.signingSecret = signingSecret
        }
    }
}
