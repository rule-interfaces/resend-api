public import Coder
public import IETF_RFC_9562
public import Resend_Types

extension Resend.Path.Contacts.Imports {
    public struct Item: Sendable {
        package let contract: ResendContracts.API
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Resend.Path.Contacts.Imports {
    public func callAsFunction(_ id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Resend.Path.Contacts.Imports.Item { .init(contract: contract, id: id) }
}

extension Resend.Path.Contacts.Imports.Item {
    public func get() async throws(Resend.Failure) -> Resend.GetContactImportResponseSuccess { try await self.contract.contacts.imports.get(id: self.id) }
}
