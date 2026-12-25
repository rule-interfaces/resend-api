public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Attachment: Hashable, Sendable, JSON.Coded {
        public var content: IETF.RFC.`4648`.Base64.Bytes?
        public var filename: String?
        public var path: String?
        public var contentType: String?
        public var contentId: String?

        public init(content: IETF.RFC.`4648`.Base64.Bytes? = nil, filename: String? = nil, path: String? = nil, contentType: String? = nil, contentId: String? = nil) {
            self.content = content
            self.filename = filename
            self.path = path
            self.contentType = contentType
            self.contentId = contentId
        }
    }
}
