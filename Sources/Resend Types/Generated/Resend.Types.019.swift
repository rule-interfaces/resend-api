public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDomainResponse: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var id: String?
        public var name: String?
        public var createdAt: String?
        public var status: Resend.CreateDomainResponse.Status?
        public var capabilities: Resend.DomainCapabilities?
        public var records: [Resend.DomainRecord]?
        public var region: String?
        public var openTracking: Bool?
        public var clickTracking: Bool?
        public var trackingSubdomain: String?

        public init(
            object: String? = nil,
            id: String? = nil,
            name: String? = nil,
            createdAt: String? = nil,
            status: Resend.CreateDomainResponse.Status? = nil,
            capabilities: Resend.DomainCapabilities? = nil,
            records: [Resend.DomainRecord]? = nil,
            region: String? = nil,
            openTracking: Bool? = nil,
            clickTracking: Bool? = nil,
            trackingSubdomain: String? = nil
        ) {
            self.object = object
            self.id = id
            self.name = name
            self.createdAt = createdAt
            self.status = status
            self.capabilities = capabilities
            self.records = records
            self.region = region
            self.openTracking = openTracking
            self.clickTracking = clickTracking
            self.trackingSubdomain = trackingSubdomain
        }
    }
}

extension Resend.CreateDomainResponse.Status {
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

extension Resend.CreateDomainResponse {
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
