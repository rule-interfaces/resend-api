public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendEmailRequest: Hashable, Sendable, JSON.Coded {
        public var from: String
        public var to: Resend.SendEmailRequest.To
        public var subject: String
        public var bcc: Resend.SendEmailRequest.Bcc?
        public var cc: Resend.SendEmailRequest.Cc?
        public var replyTo: Resend.SendEmailRequest.ReplyTo?
        public var html: String?
        public var text: String?
        public var template: Resend.SendEmailRequest.Template?
        public var headers: [String: String]?
        public var scheduledAt: String?
        public var attachments: [Resend.Attachment]?
        public var tags: [Resend.Tag]?
        public var topicId: String?

        public init(
            from: String,
            to: Resend.SendEmailRequest.To,
            subject: String,
            bcc: Resend.SendEmailRequest.Bcc? = nil,
            cc: Resend.SendEmailRequest.Cc? = nil,
            replyTo: Resend.SendEmailRequest.ReplyTo? = nil,
            html: String? = nil,
            text: String? = nil,
            template: Resend.SendEmailRequest.Template? = nil,
            headers: [String: String]? = nil,
            scheduledAt: String? = nil,
            attachments: [Resend.Attachment]? = nil,
            tags: [Resend.Tag]? = nil,
            topicId: String? = nil
        ) {
            self.from = from
            self.to = to
            self.subject = subject
            self.bcc = bcc
            self.cc = cc
            self.replyTo = replyTo
            self.html = html
            self.text = text
            self.template = template
            self.headers = headers
            self.scheduledAt = scheduledAt
            self.attachments = attachments
            self.tags = tags
            self.topicId = topicId
        }
    }
}

extension Resend.SendEmailRequest.Template {
    public enum Variables: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
        public static var coder: Resend.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .number(let value): try Double.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Resend.SendEmailRequest {
    public enum To: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
        public static var coder: Resend.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .list(let value): try JSON.Array(String.coder).json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Resend.SendEmailRequest {
    public enum Bcc: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
        public static var coder: Resend.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .list(let value): try JSON.Array(String.coder).json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Resend.SendEmailRequest {
    public enum Cc: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
        public static var coder: Resend.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .list(let value): try JSON.Array(String.coder).json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Resend.SendEmailRequest {
    public enum ReplyTo: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
        public static var coder: Resend.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .list(let value): try JSON.Array(String.coder).json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Resend.SendEmailRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Template: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var variables: [String: Resend.SendEmailRequest.Template.Variables]?

        public init(id: String, variables: [String: Resend.SendEmailRequest.Template.Variables]? = nil) {
            self.id = id
            self.variables = variables
        }
    }
}
