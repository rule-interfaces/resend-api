public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListReceivedEmailsResponse: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var hasMore: Bool?
        public var data: [Resend.ListReceivedEmailsResponse.Data]?

        public init(object: String? = nil, hasMore: Bool? = nil, data: [Resend.ListReceivedEmailsResponse.Data]? = nil) {
            self.object = object
            self.hasMore = hasMore
            self.data = data
        }
    }
}

extension Resend.ListReceivedEmailsResponse.Data.Attachments.ContentDisposition {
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

extension Resend.ListReceivedEmailsResponse.Data.Attachments {
    public enum ContentDisposition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inline
        case attachment
        case other(String)
    }
}

extension Resend.ListReceivedEmailsResponse.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Attachments: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var filename: String?
        public var contentType: String?
        public var contentId: String?
        public var contentDisposition: Resend.ListReceivedEmailsResponse.Data.Attachments.ContentDisposition?
        public var size: Int64?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            filename: String? = nil,
            contentType: String? = nil,
            contentId: String? = nil,
            contentDisposition: Resend.ListReceivedEmailsResponse.Data.Attachments.ContentDisposition? = nil,
            size: Int64? = nil
        ) {
            self.id = id
            self.filename = filename
            self.contentType = contentType
            self.contentId = contentId
            self.contentDisposition = contentDisposition
            self.size = size
        }
    }
}

extension Resend.ListReceivedEmailsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var to: [String]?
        public var from: String?
        public var subject: String?
        public var messageId: String?
        public var bcc: [String]?
        public var cc: [String]?
        public var replyTo: [String]?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var attachments: [Resend.ListReceivedEmailsResponse.Data.Attachments]?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            to: [String]? = nil,
            from: String? = nil,
            subject: String? = nil,
            messageId: String? = nil,
            bcc: [String]? = nil,
            cc: [String]? = nil,
            replyTo: [String]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            attachments: [Resend.ListReceivedEmailsResponse.Data.Attachments]? = nil
        ) {
            self.id = id
            self.to = to
            self.from = from
            self.subject = subject
            self.messageId = messageId
            self.bcc = bcc
            self.cc = cc
            self.replyTo = replyTo
            self.createdAt = createdAt
            self.attachments = attachments
        }
    }
}
