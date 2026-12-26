public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetrievedAttachment: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var filename: String?
        public var contentType: String?
        public var contentId: String?
        public var contentDisposition: Resend.RetrievedAttachment.ContentDisposition?
        public var downloadUrl: String?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var size: Int64?

        public init(
            object: String? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            filename: String? = nil,
            contentType: String? = nil,
            contentId: String? = nil,
            contentDisposition: Resend.RetrievedAttachment.ContentDisposition? = nil,
            downloadUrl: String? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            size: Int64? = nil
        ) {
            self.object = object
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

extension Resend.RetrievedAttachment.ContentDisposition {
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

extension Resend.RetrievedAttachment {
    public enum ContentDisposition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inline
        case attachment
        case other(String)
    }
}
