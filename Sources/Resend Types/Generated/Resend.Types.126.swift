public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateInboxLabelResponseSuccess: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(object: String, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.object = object
            self.id = id
        }
    }
}
