public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Domain: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var id: String?
        public var name: String?
        public var status: Resend.Domain.Status?
        public var createdAt: String?
        public var region: String?
        public var openTracking: Bool?
        public var clickTracking: Bool?
        public var trackingSubdomain: String?
        public var capabilities: Resend.DomainCapabilities?
        public var records: [Resend.DomainRecord]?

        public init(
            object: String? = nil,
            id: String? = nil,
            name: String? = nil,
            status: Resend.Domain.Status? = nil,
            createdAt: String? = nil,
            region: String? = nil,
            openTracking: Bool? = nil,
            clickTracking: Bool? = nil,
            trackingSubdomain: String? = nil,
            capabilities: Resend.DomainCapabilities? = nil,
            records: [Resend.DomainRecord]? = nil
        ) {
            self.object = object
            self.id = id
            self.name = name
            self.status = status
            self.createdAt = createdAt
            self.region = region
            self.openTracking = openTracking
            self.clickTracking = clickTracking
            self.trackingSubdomain = trackingSubdomain
            self.capabilities = capabilities
            self.records = records
        }
    }
}

extension Resend.Domain.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "verified": .verified
            case "failed": .failed
            case "not_started": .notStarted
            case "partially_verified": .partiallyVerified
            case "partially_failed": .partiallyFailed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .verified: "verified"
        case .failed: "failed"
        case .notStarted: "not_started"
        case .partiallyVerified: "partially_verified"
        case .partiallyFailed: "partially_failed"
        case .other(let value): value
        }
    }
}

extension Resend.Domain {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case verified
        case failed
        case notStarted
        case partiallyVerified
        case partiallyFailed
        case other(String)
    }
}
