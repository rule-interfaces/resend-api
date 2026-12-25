public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension Resend.Path {
    public struct Contacts: Sendable {
        let contract: Resend.API
        public var imports: Resend.Path.Contacts.Imports { .init(contract: contract) }
        public func callAsFunction(_ id: String) -> Resend.Path.Contacts.Item { .init(contract: contract, id: id) }
        public func get(limit: Int64? = nil, after: String? = nil, before: String? = nil) async throws(Resend.Failure) -> Resend.ListContactsResponseSuccess {
            try await self.contract.contacts.get(Resend.API.Contacts.Request.GetQueryQuery(limit: limit, after: after, before: before))
        }
        public func create(
            email: String,
            firstName: String? = nil,
            lastName: String? = nil,
            unsubscribed: Bool? = nil,
            properties: [String: String]? = nil,
            segments: [Resend.API.Contacts.Request.Create.Segments]? = nil,
            topics: [Resend.API.Contacts.Request.Create.Topics]? = nil,
            audienceId: String? = nil
        ) async throws(Resend.Failure) -> Resend.CreateContactResponseSuccess {
            try await self.contract.contacts.create(
                Resend.API.Contacts.Request.Create(
                    email: email,
                    firstName: firstName,
                    lastName: lastName,
                    unsubscribed: unsubscribed,
                    properties: properties,
                    segments: segments,
                    topics: topics,
                    audienceId: audienceId
                )
            )
        }

        public struct Imports: Sendable {
            let contract: Resend.API
            public func callAsFunction(_ id: String) -> Resend.Path.Contacts.Imports.Item { .init(contract: contract, id: id) }
            public func get(
                status: Resend.API.Contacts.Imports.Request.GetQueryQuery.Status? = nil,
                limit: Int64? = nil,
                after: String? = nil,
                before: String? = nil
            ) async throws(Resend.Failure) -> Resend.ListContactImportsResponseSuccess {
                try await self.contract.contacts.imports.get(Resend.API.Contacts.Imports.Request.GetQueryQuery(status: status, limit: limit, after: after, before: before))
            }
            public func create(
                file: HTTP.Body.Multipart.File,
                columnMap: String? = nil,
                onConflict: Resend.API.Contacts.Imports.Request.Create.Values.OnConflict? = nil,
                segments: String? = nil,
                topics: String? = nil
            ) async throws(Resend.Failure) -> Resend.CreateContactImportResponseSuccess {
                try await self.contract.contacts.imports.create(
                    Resend.API.Contacts.Imports.Request.Create(file: file, columnMap: columnMap, onConflict: onConflict, segments: segments, topics: topics)
                )
            }

            public struct Item: Sendable {
                let contract: Resend.API
                let id: String
                public func get() async throws(Resend.Failure) -> Resend.GetContactImportResponseSuccess { try await self.contract.contacts.imports.get(id: self.id) }
            }
        }

        public struct Item: Sendable {
            let contract: Resend.API
            let id: String
            public func get() async throws(Resend.Failure) -> Resend.GetContactResponseSuccess { try await self.contract.contacts.get(id: self.id) }
            public func update(
                email: String? = nil,
                firstName: String? = nil,
                lastName: String? = nil,
                unsubscribed: Bool? = nil,
                properties: [String: String]? = nil
            ) async throws(Resend.Failure) -> Resend.UpdateContactResponseSuccess {
                try await self.contract.contacts.update(
                    id: self.id,
                    Resend.API.Contacts.Request.Update(email: email, firstName: firstName, lastName: lastName, unsubscribed: unsubscribed, properties: properties)
                )
            }
            public func delete() async throws(Resend.Failure) -> Resend.RemoveContactResponseSuccess { try await self.contract.contacts.delete(id: self.id) }
        }
    }
}
