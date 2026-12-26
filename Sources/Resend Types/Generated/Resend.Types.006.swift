public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetReceivedEmailResponse: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var to: [String]?
        public var from: String?
        public var subject: String?
        public var messageId: String?
        public var bcc: [String]?
        public var cc: [String]?
        public var replyTo: [String]?
        public var receivedFor: [String]?
        public var authentication: Resend.GetReceivedEmailResponse.Authentication?
        public var raw: Resend.GetReceivedEmailResponse.Raw?
        public var html: String?
        public var htmlFormat: Resend.GetReceivedEmailResponse.HtmlFormat?
        public var text: String?
        public var headers: [String: String]?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var attachments: [Resend.GetReceivedEmailResponse.Attachments]?

        public init(
            object: String? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            to: [String]? = nil,
            from: String? = nil,
            subject: String? = nil,
            messageId: String? = nil,
            bcc: [String]? = nil,
            cc: [String]? = nil,
            replyTo: [String]? = nil,
            receivedFor: [String]? = nil,
            authentication: Resend.GetReceivedEmailResponse.Authentication? = nil,
            raw: Resend.GetReceivedEmailResponse.Raw? = nil,
            html: String? = nil,
            htmlFormat: Resend.GetReceivedEmailResponse.HtmlFormat? = nil,
            text: String? = nil,
            headers: [String: String]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            attachments: [Resend.GetReceivedEmailResponse.Attachments]? = nil
        ) {
            self.object = object
            self.id = id
            self.to = to
            self.from = from
            self.subject = subject
            self.messageId = messageId
            self.bcc = bcc
            self.cc = cc
            self.replyTo = replyTo
            self.receivedFor = receivedFor
            self.authentication = authentication
            self.raw = raw
            self.html = html
            self.htmlFormat = htmlFormat
            self.text = text
            self.headers = headers
            self.createdAt = createdAt
            self.attachments = attachments
        }
    }
}

extension Resend.GetReceivedEmailResponse.Authentication.Spf {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pass": .pass
            case "fail": .fail
            case "gray": .gray
            case "processing_failed": .processingFailed
            case "disabled": .disabled
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pass: "pass"
        case .fail: "fail"
        case .gray: "gray"
        case .processingFailed: "processing_failed"
        case .disabled: "disabled"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Resend.GetReceivedEmailResponse.Authentication.Dkim {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pass": .pass
            case "fail": .fail
            case "gray": .gray
            case "processing_failed": .processingFailed
            case "disabled": .disabled
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pass: "pass"
        case .fail: "fail"
        case .gray: "gray"
        case .processingFailed: "processing_failed"
        case .disabled: "disabled"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Resend.GetReceivedEmailResponse.Authentication.Dmarc {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pass": .pass
            case "fail": .fail
            case "gray": .gray
            case "processing_failed": .processingFailed
            case "disabled": .disabled
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pass: "pass"
        case .fail: "fail"
        case .gray: "gray"
        case .processingFailed: "processing_failed"
        case .disabled: "disabled"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Resend.GetReceivedEmailResponse.Authentication {
    public enum Spf: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pass
        case fail
        case gray
        case processingFailed
        case disabled
        case unknown
        case other(String)
    }
}

extension Resend.GetReceivedEmailResponse.Authentication {
    public enum Dkim: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pass
        case fail
        case gray
        case processingFailed
        case disabled
        case unknown
        case other(String)
    }
}

extension Resend.GetReceivedEmailResponse.Authentication {
    public enum Dmarc: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pass
        case fail
        case gray
        case processingFailed
        case disabled
        case unknown
        case other(String)
    }
}

extension Resend.GetReceivedEmailResponse.HtmlFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "data_uri": .dataUri
            case "cid": .cid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dataUri: "data_uri"
        case .cid: "cid"
        case .other(let value): value
        }
    }
}

extension Resend.GetReceivedEmailResponse.Attachments.ContentDisposition {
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

extension Resend.GetReceivedEmailResponse.Attachments {
    public enum ContentDisposition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inline
        case attachment
        case other(String)
    }
}

extension Resend.GetReceivedEmailResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Authentication: Hashable, Sendable, JSON.Coded {
        public var spf: Resend.GetReceivedEmailResponse.Authentication.Spf?
        public var dkim: Resend.GetReceivedEmailResponse.Authentication.Dkim?
        public var dmarc: Resend.GetReceivedEmailResponse.Authentication.Dmarc?

        public init(
            spf: Resend.GetReceivedEmailResponse.Authentication.Spf? = nil,
            dkim: Resend.GetReceivedEmailResponse.Authentication.Dkim? = nil,
            dmarc: Resend.GetReceivedEmailResponse.Authentication.Dmarc? = nil
        ) {
            self.spf = spf
            self.dkim = dkim
            self.dmarc = dmarc
        }
    }
}

extension Resend.GetReceivedEmailResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Raw: Hashable, Sendable, JSON.Coded {
        public var downloadUrl: String?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(downloadUrl: String? = nil, expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.downloadUrl = downloadUrl
            self.expiresAt = expiresAt
        }
    }
}

extension Resend.GetReceivedEmailResponse {
    public enum HtmlFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dataUri
        case cid
        case other(String)
    }
}

extension Resend.GetReceivedEmailResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Attachments: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var filename: String?
        public var contentType: String?
        public var contentId: String?
        public var contentDisposition: Resend.GetReceivedEmailResponse.Attachments.ContentDisposition?
        public var size: Int64?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            filename: String? = nil,
            contentType: String? = nil,
            contentId: String? = nil,
            contentDisposition: Resend.GetReceivedEmailResponse.Attachments.ContentDisposition? = nil,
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
