extension Resend.Path {
    public struct Automations: Sendable {
        let contract: Resend.API
        public func get(
            status: Resend.API.Automations.Request.GetQueryQuery.Status? = nil,
            limit: Int64? = nil,
            after: String? = nil,
            before: String? = nil
        ) async throws(Resend.Failure) -> Resend.ListAutomationsResponse {
            try await self.contract.automations.get(Resend.API.Automations.Request.GetQueryQuery(status: status, limit: limit, after: after, before: before))
        }
        public func create(
            name: String,
            steps: [Resend.AutomationStep],
            connections: [Resend.AutomationConnection],
            status: Resend.API.Automations.Request.Create.Status? = nil
        ) async throws(Resend.Failure) -> Resend.CreateAutomationResponse {
            try await self.contract.automations.create(Resend.API.Automations.Request.Create(name: name, steps: steps, connections: connections, status: status))
        }
    }
}
