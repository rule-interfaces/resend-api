public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InboxThreadEmailAttachment: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var filename: String?
        public var size: Int64?

        public init(id: String, filename: String? = nil, size: Int64? = nil) {
            self.id = id
            self.filename = filename
            self.size = size
        }
    }
}
