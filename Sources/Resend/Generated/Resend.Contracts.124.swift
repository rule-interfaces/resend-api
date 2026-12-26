public import JSON
public import Resend_Types

extension Resend.Path {
    public struct Identifier: Sendable {
        package let contract: ResendContracts.API
        package let identifier: String
    }
}

extension Resend.Path {
    public func identifier(_ identifier: String) -> Resend.Path.Identifier { .init(contract: contract, identifier: identifier) }
}

extension Resend.Path.Identifier {
    public func get() async throws(Resend.Failure) -> Resend.Event { try await self.contract.events.get(identifier: self.identifier) }

    public func update(schema: JSON? = nil) async throws(Resend.Failure) -> Resend.UpdateEventResponse {
        try await self.contract.events.update(identifier: self.identifier, ResendContracts.API.Events.Request.Update(schema: schema))
    }

    public func delete() async throws(Resend.Failure) -> Resend.RemoveEventResponse { try await self.contract.events.delete(identifier: self.identifier) }
}
