public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InboxDraftAttachment: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var filename: String
        public var contentType: String
        public var size: Int64

        public init(id: String, filename: String, contentType: String, size: Int64) {
            self.id = id
            self.filename = filename
            self.contentType = contentType
            self.size = size
        }
    }
}
