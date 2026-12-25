public import JSON

extension Resend.Path {
    public struct Identifier: Sendable {
        let contract: Resend.API
        let identifier: String
        public func get() async throws(Resend.Failure) -> Resend.Event { try await self.contract.events.get(identifier: self.identifier) }
        public func update(schema: JSON? = nil) async throws(Resend.Failure) -> Resend.UpdateEventResponse {
            try await self.contract.events.update(identifier: self.identifier, Resend.API.Events.Request.Update(schema: schema))
        }
        public func delete() async throws(Resend.Failure) -> Resend.RemoveEventResponse { try await self.contract.events.delete(identifier: self.identifier) }
    }
}
