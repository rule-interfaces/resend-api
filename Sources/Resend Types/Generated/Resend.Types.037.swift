public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Template: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var id: String?
        public var currentVersionId: String?
        public var name: String?
        public var alias: String?
        public var from: String?
        public var subject: String?
        public var replyTo: [String]?
        public var html: String?
        public var text: String?
        public var variables: [Resend.TemplateVariable]?
        public var createdAt: String?
        public var updatedAt: String?
        public var status: Resend.Template.Status?
        public var publishedAt: String?
        public var hasUnpublishedVersions: Bool?

        public init(
            object: String? = nil,
            id: String? = nil,
            currentVersionId: String? = nil,
            name: String? = nil,
            alias: String? = nil,
            from: String? = nil,
            subject: String? = nil,
            replyTo: [String]? = nil,
            html: String? = nil,
            text: String? = nil,
            variables: [Resend.TemplateVariable]? = nil,
            createdAt: String? = nil,
            updatedAt: String? = nil,
            status: Resend.Template.Status? = nil,
            publishedAt: String? = nil,
            hasUnpublishedVersions: Bool? = nil
        ) {
            self.object = object
            self.id = id
            self.currentVersionId = currentVersionId
            self.name = name
            self.alias = alias
            self.from = from
            self.subject = subject
            self.replyTo = replyTo
            self.html = html
            self.text = text
            self.variables = variables
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.status = status
            self.publishedAt = publishedAt
            self.hasUnpublishedVersions = hasUnpublishedVersions
        }
    }
}

extension Resend.Template.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "draft": .draft
            case "published": .published
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "draft"
        case .published: "published"
        case .other(let value): value
        }
    }
}

extension Resend.Template {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case published
        case other(String)
    }
}
