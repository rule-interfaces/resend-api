public import Resend_Types

extension Resend.Path {
    public struct Contact: Sendable {
        package let contract: ResendContracts.API
        package let contactId: String
    }
}

extension Resend.Path {
    public func contact(_ contactId: String) -> Resend.Path.Contact { .init(contract: contract, contactId: contactId) }
}
