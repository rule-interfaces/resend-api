public import Coder
public import Form
import Form_IETF_RFC_4122
public import IETF_RFC_9562
public import Resend_Types

extension Resend.Path.Emails {
    public struct Receiving: Sendable {
        package let contract: ResendContracts.API
    }
}

extension Resend.Path.Emails {
    public var receiving: Resend.Path.Emails.Receiving { .init(contract: contract) }
}

extension Resend.Path.Emails.Receiving {
    public func get(
        limit: Int64? = nil,
        after: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        before: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        to: Resend.Joined<String>? = nil,
        startDate: String? = nil,
        endDate: String? = nil
    ) async throws(Resend.Failure) -> Resend.ListReceivedEmailsResponse {
        try await self.contract.emails.receiving.get(ResendContracts.API.Emails.Receiving.Request.GetQuery(limit: limit, after: after, before: before, to: to, startDate: startDate, endDate: endDate))
    }
}
