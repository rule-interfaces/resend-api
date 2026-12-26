public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InboxDraftAttachment: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var filename: String
        public var contentType: String
        public var size: Int64

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, filename: String, contentType: String, size: Int64) {
            self.id = id
            self.filename = filename
            self.contentType = contentType
            self.size = size
        }
    }
}
