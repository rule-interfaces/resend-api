public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InboxThreadLabel: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var color: String

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, name: String, color: String) {
            self.id = id
            self.name = name
            self.color = color
        }
    }
}
