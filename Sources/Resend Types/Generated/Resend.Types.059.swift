public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListBroadcastRecipientsResponseSuccess: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var hasMore: Bool?
        public var data: [Resend.ListBroadcastRecipientsResponseSuccess.Data]?

        public init(object: String? = nil, hasMore: Bool? = nil, data: [Resend.ListBroadcastRecipientsResponseSuccess.Data]? = nil) {
            self.object = object
            self.hasMore = hasMore
            self.data = data
        }
    }
}

extension Resend.ListBroadcastRecipientsResponseSuccess.Data.BounceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "permanent": .permanent
            case "transient": .transient
            case "undetermined": .undetermined
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .permanent: "permanent"
        case .transient: "transient"
        case .undetermined: "undetermined"
        case .other(let value): value
        }
    }
}

extension Resend.ListBroadcastRecipientsResponseSuccess.Data {
    public enum BounceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case permanent
        case transient
        case undetermined
        case other(String)
    }
}

extension Resend.ListBroadcastRecipientsResponseSuccess.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClickedLinks: Hashable, Sendable, JSON.Coded {
        public var url: String?
        public var clicks: Int64?

        public init(url: String? = nil, clicks: Int64? = nil) {
            self.url = url
            self.clicks = clicks
        }
    }
}

extension Resend.ListBroadcastRecipientsResponseSuccess {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var contactId: String?
        public var email: String?
        public var count: Int64?
        public var bounceType: Resend.ListBroadcastRecipientsResponseSuccess.Data.BounceType?
        public var clickedLinks: [Resend.ListBroadcastRecipientsResponseSuccess.Data.ClickedLinks]?

        public init(
            id: String? = nil,
            contactId: String? = nil,
            email: String? = nil,
            count: Int64? = nil,
            bounceType: Resend.ListBroadcastRecipientsResponseSuccess.Data.BounceType? = nil,
            clickedLinks: [Resend.ListBroadcastRecipientsResponseSuccess.Data.ClickedLinks]? = nil
        ) {
            self.id = id
            self.contactId = contactId
            self.email = email
            self.count = count
            self.bounceType = bounceType
            self.clickedLinks = clickedLinks
        }
    }
}
