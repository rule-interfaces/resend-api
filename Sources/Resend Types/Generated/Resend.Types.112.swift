public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Event: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var name: String?
        public var schema: JSON?
        public var createdAt: String?
        public var updatedAt: String?

        public init(object: String? = nil, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, name: String? = nil, schema: JSON? = nil, createdAt: String? = nil, updatedAt: String? = nil) {
            self.object = object
            self.id = id
            self.name = name
            self.schema = schema
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}
