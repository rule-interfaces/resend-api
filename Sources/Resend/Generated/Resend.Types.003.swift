public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListAttachmentsResponse: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var hasMore: Bool?
        public var data: [Resend.ListAttachmentsResponse.Data]?

        public init(object: String? = nil, hasMore: Bool? = nil, data: [Resend.ListAttachmentsResponse.Data]? = nil) {
            self.object = object
            self.hasMore = hasMore
            self.data = data
        }
    }
}

extension Resend.ListAttachmentsResponse.Data {
    public enum ContentDisposition: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case inline
        case attachment
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "inline": .inline
                case "attachment": .attachment
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .inline: "inline"
            case .attachment: "attachment"
            case .other(let value): value
            }
        }
    }
}

extension Resend.ListAttachmentsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var filename: String?
        public var contentType: String?
        public var contentId: String?
        public var contentDisposition: Resend.ListAttachmentsResponse.Data.ContentDisposition?
        public var downloadUrl: String?
        public var expiresAt: String?
        public var size: Int64?

        public init(
            id: String? = nil,
            filename: String? = nil,
            contentType: String? = nil,
            contentId: String? = nil,
            contentDisposition: Resend.ListAttachmentsResponse.Data.ContentDisposition? = nil,
            downloadUrl: String? = nil,
            expiresAt: String? = nil,
            size: Int64? = nil
        ) {
            self.id = id
            self.filename = filename
            self.contentType = contentType
            self.contentId = contentId
            self.contentDisposition = contentDisposition
            self.downloadUrl = downloadUrl
            self.expiresAt = expiresAt
            self.size = size
        }
    }
}
