public import Resend_Types

extension Resend.Path.Events {
    public struct Send: Sendable {
        package let contract: ResendContracts.API
    }
}

extension Resend.Path.Events {
    public var send: Resend.Path.Events.Send { .init(contract: contract) }
}

extension Resend.Path.Events.Send {
    public func create(
        _ headers: ResendContracts.API.Events.Send.Request.CreateHeaders,
        _ request: ResendContracts.API.Events.Send.Request.Create
    ) async throws(Resend.Failure) -> Resend.SendEventResponse {
        try await self.contract.events.send.create(headers, request)
    }
}
