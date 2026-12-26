public import Resend_Types

extension Resend.Path.Domain {
    public struct ConnectLink: Sendable {
        package let contract: ResendContracts.API
        package let domainId: String
    }
}

extension Resend.Path.Domain {
    public var connectLink: Resend.Path.Domain.ConnectLink { .init(contract: contract, domainId: domainId) }
}

extension Resend.Path.Domain.ConnectLink {
    public func get() async throws(Resend.Failure) -> Resend.DomainConnectLinkResponse { try await self.contract.domains.connectLink.get(domainId: self.domainId) }
}
