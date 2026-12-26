public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import Resend_Types

extension Resend.Path.Contacts {
    public struct Imports: Sendable {
        package let contract: ResendContracts.API
    }
}

extension Resend.Path.Contacts {
    public var imports: Resend.Path.Contacts.Imports { .init(contract: contract) }
}

extension Resend.Path.Contacts.Imports {
    public func get(
        status: ResendContracts.API.Contacts.Imports.Request.GetQuery.Status? = nil,
        limit: Int64? = nil,
        after: String? = nil,
        before: String? = nil
    ) async throws(Resend.Failure) -> Resend.ListContactImportsResponseSuccess {
        try await self.contract.contacts.imports.get(ResendContracts.API.Contacts.Imports.Request.GetQuery(status: status, limit: limit, after: after, before: before))
    }

    public func create(
        file: HTTP.Body.Multipart.File,
        columnMap: String? = nil,
        onConflict: ResendContracts.API.Contacts.Imports.Request.Create.Values.OnConflict? = nil,
        segments: String? = nil,
        topics: String? = nil
    ) async throws(Resend.Failure) -> Resend.CreateContactImportResponseSuccess {
        try await self.contract.contacts.imports.create(
            ResendContracts.API.Contacts.Imports.Request.Create(file: file, columnMap: columnMap, onConflict: onConflict, segments: segments, topics: topics)
        )
    }
}
