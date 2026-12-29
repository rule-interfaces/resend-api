public import Resend_Types

extension Resend.Path {
    public struct Audiences: Sendable {
        package let contract: ResendContracts.API
    }
}

extension Resend.Path {
    public var audiences: Resend.Path.Audiences { .init(contract: contract) }
}

extension Resend.Path.Audiences {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Resend.Failure) -> Resend.ListAudiencesResponseSuccess { try await self.contract.audiences.get() }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(name: String) async throws(Resend.Failure) -> Resend.CreateAudienceResponseSuccess {
        try await self.contract.audiences.create(ResendContracts.API.Audiences.Request.Create(name: name))
    }
}
