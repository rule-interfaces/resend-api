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

extension Resend.DomainRecord {
    public enum Record: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case sPF
        case dKIM
        case receiving
        case tracking
        case trackingCAA
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "SPF": .sPF
                case "DKIM": .dKIM
                case "Receiving": .receiving
                case "Tracking": .tracking
                case "TrackingCAA": .trackingCAA
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .sPF: "SPF"
            case .dKIM: "DKIM"
            case .receiving: "Receiving"
            case .tracking: "Tracking"
            case .trackingCAA: "TrackingCAA"
            case .other(let value): value
            }
        }
    }
}

extension Resend.DomainRecord {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case mX
        case tXT
        case cNAME
        case cAA
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "MX": .mX
                case "TXT": .tXT
                case "CNAME": .cNAME
                case "CAA": .cAA
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .mX: "MX"
            case .tXT: "TXT"
            case .cNAME: "CNAME"
            case .cAA: "CAA"
            case .other(let value): value
            }
        }
    }
}

extension Resend.DomainRecord {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case pending
        case verified
        case failed
        case temporaryFailure
        case notStarted
        case other(String)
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
        public var rawValue: String {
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
}
