public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityCheck: Hashable, Sendable, JSON.Coded {
        public let object: Resend.SecurityCheck.Object
        public var id: String
        public var severity: Resend.SecurityCheck.Severity
        public var status: Resend.SecurityCheck.Status
        public var name: String
        public var description: String
        public var criteria: String
        public var findingCount: Int64
        public var dashboardUrl: String?
        public var updatedAt: String?
        public var statusChangedAt: String?

        public init(
            id: String,
            severity: Resend.SecurityCheck.Severity,
            status: Resend.SecurityCheck.Status,
            name: String,
            description: String,
            criteria: String,
            findingCount: Int64,
            dashboardUrl: String? = nil,
            updatedAt: String? = nil,
            statusChangedAt: String? = nil
        ) {
            self.id = id
            self.severity = severity
            self.status = status
            self.name = name
            self.description = description
            self.criteria = criteria
            self.findingCount = findingCount
            self.dashboardUrl = dashboardUrl
            self.updatedAt = updatedAt
            self.statusChangedAt = statusChangedAt
            self.object = .securityCheck
        }

        private init(
            object: Resend.SecurityCheck.Object,
            id: String,
            severity: Resend.SecurityCheck.Severity,
            status: Resend.SecurityCheck.Status,
            name: String,
            description: String,
            criteria: String,
            findingCount: Int64,
            dashboardUrl: String?,
            updatedAt: String?,
            statusChangedAt: String?
        ) {
            self.object = object
            self.id = id
            self.severity = severity
            self.status = status
            self.name = name
            self.description = description
            self.criteria = criteria
            self.findingCount = findingCount
            self.dashboardUrl = dashboardUrl
            self.updatedAt = updatedAt
            self.statusChangedAt = statusChangedAt
        }
    }
}

extension Resend.SecurityCheck.Object {
    public var description: String { rawValue }
}

extension Resend.SecurityCheck.Severity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "high": .high
            case "medium": .medium
            case "low": .low
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .high: "high"
        case .medium: "medium"
        case .low: "low"
        case .other(let value): value
        }
    }
}

extension Resend.SecurityCheck.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "passed": .passed
            case "failed": .failed
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .passed: "passed"
        case .failed: "failed"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Resend.SecurityCheck {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case securityCheck = "security_check"
    }
}

extension Resend.SecurityCheck {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case high
        case medium
        case low
        case other(String)
    }
}

extension Resend.SecurityCheck {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case passed
        case failed
        case unknown
        case other(String)
    }
}
