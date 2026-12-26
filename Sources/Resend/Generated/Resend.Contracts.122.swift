public import Coder
public import IETF_RFC_9562
public import Resend_Types

extension Resend.Path.Automation {
    public struct Runs: Sendable {
        package let contract: ResendContracts.API
        package let automationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Resend.Path.Automation {
    public var runs: Resend.Path.Automation.Runs { .init(contract: contract, automationId: automationId) }
}

extension Resend.Path.Automation.Runs {
    public func get(status: String? = nil, limit: Int64? = nil, after: String? = nil, before: String? = nil) async throws(Resend.Failure) -> Resend.ListAutomationRunsResponse {
        try await self.contract.automations.runs.get(
            automationId: self.automationId,
            ResendContracts.API.Automations.Runs.Request.GetAutomationIdQuery(status: status, limit: limit, after: after, before: before)
        )
    }
}
