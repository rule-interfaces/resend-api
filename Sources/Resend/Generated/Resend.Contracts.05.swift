public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Resend.API.Emails {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Metrics: Metrics.Interface, Sendable {
        public protocol Interface {
            func get(_ query: Resend.API.Emails.Metrics.Request.GetQuery) async throws(Resend.Failure) -> Resend.GetEmailsMetricsResponse
        }
    }
}

extension Resend.API.Emails.Metrics: HTTP.Interface {}

extension Resend.API.Emails.Metrics.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "emails/metrics"
        HTTP.Query.form(Resend.API.Emails.Metrics.Request.GetQuery.self)
    }
}

extension Resend.API.Emails.Metrics {
    public enum Request {}
}

extension Resend.API.Emails.Metrics.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var startDate: String?
        public var endDate: String?
        public var timezone: String?
        public var granularity: Resend.API.Emails.Metrics.Request.GetQuery.Granularity?
        public var metrics: Resend.Joined<Resend.API.Emails.Metrics.Request.GetQuery.Metrics>?
        public var dimensions: Resend.Joined<Resend.API.Emails.Metrics.Request.GetQuery.Dimensions>?
        public var domainId: Resend.Joined<String>?
        public var emailId: Resend.Joined<String>?
        public var broadcastId: Resend.Joined<String>?

        public init(
            startDate: String? = nil,
            endDate: String? = nil,
            timezone: String? = nil,
            granularity: Resend.API.Emails.Metrics.Request.GetQuery.Granularity? = nil,
            metrics: Resend.Joined<Resend.API.Emails.Metrics.Request.GetQuery.Metrics>? = nil,
            dimensions: Resend.Joined<Resend.API.Emails.Metrics.Request.GetQuery.Dimensions>? = nil,
            domainId: Resend.Joined<String>? = nil,
            emailId: Resend.Joined<String>? = nil,
            broadcastId: Resend.Joined<String>? = nil
        ) {
            self.startDate = startDate
            self.endDate = endDate
            self.timezone = timezone
            self.granularity = granularity
            self.metrics = metrics
            self.dimensions = dimensions
            self.domainId = domainId
            self.emailId = emailId
            self.broadcastId = broadcastId
        }
    }
}

extension Resend.API.Emails.Metrics.Request.GetQuery {
    public enum Granularity: String, Hashable, Sendable, Form.Coded {
        case hourly
        case daily
        case weekly
        case monthly
    }
}

extension Resend.API.Emails.Metrics.Request.GetQuery {
    public enum Metrics: String, Hashable, Sendable, Form.Coded {
        case received
        case delivered
        case complained
        case suppressed
        case bounced
        case bouncedTransient = "bounced_transient"
        case bouncedPermanent = "bounced_permanent"
        case bouncedUndetermined = "bounced_undetermined"
        case opened
        case clicked
        case unsubscribed
        case deliveryDelayed = "delivery_delayed"
        case failed
        case sent
        case uniqueOpened = "unique_opened"
        case uniqueClicked = "unique_clicked"
        case deliveryRate = "delivery_rate"
        case openRate = "open_rate"
        case clickRate = "click_rate"
        case bounceRate = "bounce_rate"
        case complaintRate = "complaint_rate"
        case unsubscribeRate = "unsubscribe_rate"
    }
}

extension Resend.API.Emails.Metrics.Request.GetQuery {
    public enum Dimensions: String, Hashable, Sendable, Form.Coded {
        case period
        case domain
        case email
        case broadcast
    }
}
