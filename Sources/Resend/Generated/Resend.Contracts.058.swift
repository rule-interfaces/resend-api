public import Coder
public import Form
public import Form_IETF_RFC_4122
public import IETF_RFC_9562
public import Resend_Types

extension Resend.Path.Emails {
    public struct Metrics: Sendable {
        package let contract: ResendContracts.API
    }
}

extension Resend.Path.Emails {
    public var metrics: Resend.Path.Emails.Metrics { .init(contract: contract) }
}

extension Resend.Path.Emails.Metrics {
    public func get(
        startDate: String? = nil,
        endDate: String? = nil,
        timezone: String? = nil,
        granularity: ResendContracts.API.Emails.Metrics.Request.GetQuery.Granularity? = nil,
        metrics: Resend.Joined<ResendContracts.API.Emails.Metrics.Request.GetQuery.Metrics>? = nil,
        dimensions: Resend.Joined<ResendContracts.API.Emails.Metrics.Request.GetQuery.Dimensions>? = nil,
        domainId: Resend.Joined<Coder::Coder.Text<IETF.RFC.`9562`.UUID>>? = nil,
        emailId: Resend.Joined<Coder::Coder.Text<IETF.RFC.`9562`.UUID>>? = nil,
        broadcastId: Resend.Joined<Coder::Coder.Text<IETF.RFC.`9562`.UUID>>? = nil
    ) async throws(Resend.Failure) -> Resend.GetEmailsMetricsResponse {
        try await self.contract.emails.metrics.get(
            ResendContracts.API.Emails.Metrics.Request.GetQuery(
                startDate: startDate,
                endDate: endDate,
                timezone: timezone,
                granularity: granularity,
                metrics: metrics,
                dimensions: dimensions,
                domainId: domainId,
                emailId: emailId,
                broadcastId: broadcastId
            )
        )
    }
}
