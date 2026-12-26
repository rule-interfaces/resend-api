public import JSON
public import Resend_Types

extension Resend.Path {
    public struct Events: Sendable {
        package let contract: ResendContracts.API
    }
}

extension Resend.Path {
    public var events: Resend.Path.Events { .init(contract: contract) }
}

extension Resend.Path.Events {
    public func get(limit: Int64? = nil, after: String? = nil, before: String? = nil) async throws(Resend.Failure) -> Resend.ListEventsResponse {
        try await self.contract.events.get(ResendContracts.API.Events.Request.GetQuery(limit: limit, after: after, before: before))
    }

    public func create(name: String, schema: JSON? = nil) async throws(Resend.Failure) -> Resend.CreateEventResponse {
        try await self.contract.events.create(ResendContracts.API.Events.Request.Create(name: name, schema: schema))
    }
}
