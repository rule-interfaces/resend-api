public import Resend_Types

extension Resend.Path {
    public struct Automations: Sendable {
        package let contract: ResendContracts.API
    }
}

extension Resend.Path {
    public var automations: Resend.Path.Automations { .init(contract: contract) }
}

extension Resend.Path.Automations {
    public func get(
        status: ResendContracts.API.Automations.Request.GetQuery.Status? = nil,
        limit: Int64? = nil,
        after: String? = nil,
        before: String? = nil
    ) async throws(Resend.Failure) -> Resend.ListAutomationsResponse {
        try await self.contract.automations.get(ResendContracts.API.Automations.Request.GetQuery(status: status, limit: limit, after: after, before: before))
    }

    public func create(
        name: String,
        steps: [Resend.AutomationStep],
        connections: [Resend.AutomationConnection],
        status: ResendContracts.API.Automations.Request.Create.Status? = nil
    ) async throws(Resend.Failure) -> Resend.CreateAutomationResponse {
        try await self.contract.automations.create(ResendContracts.API.Automations.Request.Create(name: name, steps: steps, connections: connections, status: status))
    }
}
