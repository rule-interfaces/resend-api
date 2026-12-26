public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemplateListItem: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var status: Resend.TemplateListItem.Status?
        public var publishedAt: String?
        public var createdAt: String?
        public var updatedAt: String?
        public var alias: String?

        public init(
            id: String? = nil,
            name: String? = nil,
            status: Resend.TemplateListItem.Status? = nil,
            publishedAt: String? = nil,
            createdAt: String? = nil,
            updatedAt: String? = nil,
            alias: String? = nil
        ) {
            self.id = id
            self.name = name
            self.status = status
            self.publishedAt = publishedAt
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.alias = alias
        }
    }
}

extension Resend.TemplateListItem.Status {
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

extension Resend.TemplateListItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case published
        case other(String)
    }
}
