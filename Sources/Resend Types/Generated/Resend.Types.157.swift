public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DomainRecord: Hashable, Sendable, JSON.Coded {
        public var record: Resend.DomainRecord.Record?
        public var name: String?
        public var type: Resend.DomainRecord.TypeValue?
        public var ttl: String?
        public var status: Resend.DomainRecord.Status?
        public var value: String?
        public var priority: Int64?

        public init(
            record: Resend.DomainRecord.Record? = nil,
            name: String? = nil,
            type: Resend.DomainRecord.TypeValue? = nil,
            ttl: String? = nil,
            status: Resend.DomainRecord.Status? = nil,
            value: String? = nil,
            priority: Int64? = nil
        ) {
            self.record = record
            self.name = name
            self.type = type
            self.ttl = ttl
            self.status = status
            self.value = value
            self.priority = priority
        }
    }
}

extension Resend.DomainRecord.Record {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SPF": .spf
            case "DKIM": .dkim
            case "Receiving": .receiving
            case "Tracking": .tracking
            case "TrackingCAA": .trackingCaa
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .spf: "SPF"
        case .dkim: "DKIM"
        case .receiving: "Receiving"
        case .tracking: "Tracking"
        case .trackingCaa: "TrackingCAA"
        case .other(let value): value
        }
    }
}

extension Resend.DomainRecord.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MX": .mx
            case "TXT": .txt
            case "CNAME": .cname
            case "CAA": .caa
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mx: "MX"
        case .txt: "TXT"
        case .cname: "CNAME"
        case .caa: "CAA"
        case .other(let value): value
        }
    }
}

extension Resend.DomainRecord.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "verified": .verified
            case "failed": .failed
            case "temporary_failure": .temporaryFailure
            case "not_started": .notStarted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .verified: "verified"
        case .failed: "failed"
        case .temporaryFailure: "temporary_failure"
        case .notStarted: "not_started"
        case .other(let value): value
        }
    }
}

extension Resend.DomainRecord {
    public enum Record: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case spf
        case dkim
        case receiving
        case tracking
        case trackingCaa
        case other(String)
    }
}

extension Resend.DomainRecord {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mx
        case txt
        case cname
        case caa
        case other(String)
    }
}

extension Resend.DomainRecord {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case verified
        case failed
        case temporaryFailure
        case notStarted
        case other(String)
    }
}
