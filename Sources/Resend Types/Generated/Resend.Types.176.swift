public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InboxLabel: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var color: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, name: String, color: String, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.id = id
            self.name = name
            self.color = color
            self.createdAt = createdAt
        }
    }
}
