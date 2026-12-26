public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RevokeOAuthGrantResponse: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var id: String?
        public var revokedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var revokedReason: String?

        public init(object: String? = nil, id: String? = nil, revokedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, revokedReason: String? = nil) {
            self.object = object
            self.id = id
            self.revokedAt = revokedAt
            self.revokedReason = revokedReason
        }
    }
}
