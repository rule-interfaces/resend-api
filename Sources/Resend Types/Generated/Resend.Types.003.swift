public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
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

extension Resend.ListAttachmentsResponse.Data.ContentDisposition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "inline": .inline
            case "attachment": .attachment
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inline: "inline"
        case .attachment: "attachment"
        case .other(let value): value
        }
    }
}

extension Resend.ListAttachmentsResponse.Data {
    public enum ContentDisposition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inline
        case attachment
        case other(String)
    }
}

extension Resend.ListAttachmentsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var filename: String?
        public var contentType: String?
        public var contentId: String?
        public var contentDisposition: Resend.ListAttachmentsResponse.Data.ContentDisposition?
        public var downloadUrl: String?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var size: Int64?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            filename: String? = nil,
            contentType: String? = nil,
            contentId: String? = nil,
            contentDisposition: Resend.ListAttachmentsResponse.Data.ContentDisposition? = nil,
            downloadUrl: String? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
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
