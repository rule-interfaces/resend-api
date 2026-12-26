public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetEmailsMetricsResponse: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var startDate: String?
        public var endDate: String?
        public var metrics: [String]?
        public var dimensions: [Resend.GetEmailsMetricsResponse.Dimensions]?
        public var granularity: Resend.GetEmailsMetricsResponse.Granularity?
        public var totals: [String: Double]?
        public var data: [Resend.EmailMetricsDataRow]?

        public init(
            object: String? = nil,
            startDate: String? = nil,
            endDate: String? = nil,
            metrics: [String]? = nil,
            dimensions: [Resend.GetEmailsMetricsResponse.Dimensions]? = nil,
            granularity: Resend.GetEmailsMetricsResponse.Granularity? = nil,
            totals: [String: Double]? = nil,
            data: [Resend.EmailMetricsDataRow]? = nil
        ) {
            self.object = object
            self.startDate = startDate
            self.endDate = endDate
            self.metrics = metrics
            self.dimensions = dimensions
            self.granularity = granularity
            self.totals = totals
            self.data = data
        }
    }
}

extension Resend.GetEmailsMetricsResponse.Dimensions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "period": .period
            case "domain": .domain
            case "email": .email
            case "broadcast": .broadcast
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .period: "period"
        case .domain: "domain"
        case .email: "email"
        case .broadcast: "broadcast"
        case .other(let value): value
        }
    }
}

extension Resend.GetEmailsMetricsResponse.Granularity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "hourly": .hourly
            case "daily": .daily
            case "weekly": .weekly
            case "monthly": .monthly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hourly: "hourly"
        case .daily: "daily"
        case .weekly: "weekly"
        case .monthly: "monthly"
        case .other(let value): value
        }
    }
}

extension Resend.GetEmailsMetricsResponse {
    public enum Dimensions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case period
        case domain
        case email
        case broadcast
        case other(String)
    }
}

extension Resend.GetEmailsMetricsResponse {
    public enum Granularity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hourly
        case daily
        case weekly
        case monthly
        case other(String)
    }
}
