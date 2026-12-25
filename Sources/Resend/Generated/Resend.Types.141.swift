public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InboxDraftAttachmentInput: Hashable, Sendable, JSON.Coded {
        public var filename: String
        public var content: IETF.RFC.`4648`.Base64.Bytes?
        public var path: String?
        public var contentType: String?

        public init(filename: String, content: IETF.RFC.`4648`.Base64.Bytes? = nil, path: String? = nil, contentType: String? = nil) {
            self.filename = filename
            self.content = content
            self.path = path
            self.contentType = contentType
        }
    }
}
