public import Coder
public import Email
public import IETF_RFC_9562
public import JSON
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
        event: String,
        contactId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        email: Coder::Coder.Text<Email::Email.Address>? = nil,
        payload: JSON? = nil,
        idempotencyKey: String? = nil
    ) async throws(Resend.Failure) -> Resend.SendEventResponse {
        try await self.contract.events.send.create(
            ResendContracts.API.Events.Send.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            ResendContracts.API.Events.Send.Request.Create(event: event, contactId: contactId, email: email, payload: payload)
        )
    }
}
