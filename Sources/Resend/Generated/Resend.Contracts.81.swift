extension Resend.Path {
    public struct Automation: Sendable {
        let contract: Resend.API
        let automationId: String
        public var runs: Resend.Path.Automation.Runs { .init(contract: contract, automationId: automationId) }
        public func run(_ runId: String) -> Resend.Path.Automation.Run { .init(contract: contract, automationId: automationId, runId: runId) }
        public func get() async throws(Resend.Failure) -> Resend.Automation { try await self.contract.automations.get(automationId: self.automationId) }
        public func update(
            name: String? = nil,
            status: Resend.API.Automations.Request.Update.Status? = nil,
            steps: [Resend.AutomationStep]? = nil,
            connections: [Resend.AutomationConnection]? = nil
        ) async throws(Resend.Failure) -> Resend.PatchAutomationResponse {
            try await self.contract.automations.update(automationId: self.automationId, Resend.API.Automations.Request.Update(name: name, status: status, steps: steps, connections: connections))
        }
        public func delete() async throws(Resend.Failure) -> Resend.DeleteAutomationResponse { try await self.contract.automations.delete(automationId: self.automationId) }
        public func duplicate() async throws(Resend.Failure) -> Resend.DuplicateAutomationResponse { try await self.contract.automations.duplicate(automationId: self.automationId) }
        public func stop(drain: Bool? = nil) async throws(Resend.Failure) -> Resend.StopAutomationResponse {
            try await self.contract.automations.stop(automationId: self.automationId, Resend.API.Automations.Request.Stop(drain: drain))
        }

        public struct Runs: Sendable {
            let contract: Resend.API
            let automationId: String
            public func get(status: String? = nil, limit: Int64? = nil, after: String? = nil, before: String? = nil) async throws(Resend.Failure) -> Resend.ListAutomationRunsResponse {
                try await self.contract.automations.runs.get(
                    automationId: self.automationId,
                    Resend.API.Automations.Runs.Request.GetAutomationIdQueryQuery(status: status, limit: limit, after: after, before: before)
                )
            }
        }

        public struct Run: Sendable {
            let contract: Resend.API
            let automationId: String
            let runId: String
            public func get() async throws(Resend.Failure) -> Resend.AutomationRun { try await self.contract.automations.runs.get(automationId: self.automationId, runId: self.runId) }
            public func cancel() async throws(Resend.Failure) -> Resend.CancelAutomationRunResponse {
                try await self.contract.automations.runs.cancel(automationId: self.automationId, runId: self.runId)
            }
            public func retry() async throws(Resend.Failure) -> Resend.RetryAutomationRunResponse { try await self.contract.automations.runs.retry(automationId: self.automationId, runId: self.runId) }
        }
    }
}
