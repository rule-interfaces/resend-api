public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DomainClaim: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var id: String?
        public var name: String?
        public var status: Resend.DomainClaim.Status?
        public var domainId: String?
        public var region: Resend.DomainClaim.Region?
        public var record: Resend.DomainClaimRecord?
        public var blockedReason: Resend.DomainClaim.BlockedReason?
        public var failureReason: String?
        public var createdAt: String?
        public var expiresAt: String?

        public init(
            object: String? = nil,
            id: String? = nil,
            name: String? = nil,
            status: Resend.DomainClaim.Status? = nil,
            domainId: String? = nil,
            region: Resend.DomainClaim.Region? = nil,
            record: Resend.DomainClaimRecord? = nil,
            blockedReason: Resend.DomainClaim.BlockedReason? = nil,
            failureReason: String? = nil,
            createdAt: String? = nil,
            expiresAt: String? = nil
        ) {
            self.object = object
            self.id = id
            self.name = name
            self.status = status
            self.domainId = domainId
            self.region = region
            self.record = record
            self.blockedReason = blockedReason
            self.failureReason = failureReason
            self.createdAt = createdAt
            self.expiresAt = expiresAt
        }
    }
}

extension Resend.DomainClaim.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "verified": .verified
            case "completed": .completed
            case "blocked": .blocked
            case "expired": .expired
            case "superseded": .superseded
            case "canceled": .canceled
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .verified: "verified"
        case .completed: "completed"
        case .blocked: "blocked"
        case .expired: "expired"
        case .superseded: "superseded"
        case .canceled: "canceled"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Resend.DomainClaim.Region {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "us-east-1": .usEastminusOne
            case "eu-west-1": .euWestminusOne
            case "sa-east-1": .saEastminusOne
            case "ap-northeast-1": .apNortheastminusOne
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .usEastminusOne: "us-east-1"
        case .euWestminusOne: "eu-west-1"
        case .saEastminusOne: "sa-east-1"
        case .apNortheastminusOne: "ap-northeast-1"
        case .other(let value): value
        }
    }
}

extension Resend.DomainClaim.BlockedReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "grace_period": .gracePeriod
            case "recent_owner_activity": .recentOwnerActivity
            case "pending_scheduled_emails": .pendingScheduledEmails
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gracePeriod: "grace_period"
        case .recentOwnerActivity: "recent_owner_activity"
        case .pendingScheduledEmails: "pending_scheduled_emails"
        case .other(let value): value
        }
    }
}

extension Resend.DomainClaim {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case verified
        case completed
        case blocked
        case expired
        case superseded
        case canceled
        case failed
        case other(String)
    }
}

extension Resend.DomainClaim {
    public enum Region: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case usEastminusOne
        case euWestminusOne
        case saEastminusOne
        case apNortheastminusOne
        case other(String)
    }
}

extension Resend.DomainClaim {
    public enum BlockedReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gracePeriod
        case recentOwnerActivity
        case pendingScheduledEmails
        case other(String)
    }
}
