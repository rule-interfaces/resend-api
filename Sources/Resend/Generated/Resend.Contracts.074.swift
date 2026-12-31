public import Resend_Types

extension Resend.Path {
    public struct Contacts: Sendable {
        package let contract: ResendContracts.API
    }
}

extension Resend.Path {
    public var contacts: Resend.Path.Contacts { .init(contract: contract) }
}

extension Resend.Path.Contacts {
    public func get(limit: Int64? = nil, after: String? = nil, before: String? = nil) async throws(Resend.Failure) -> Resend.ListContactsResponseSuccess {
        try await self.contract.contacts.get(ResendContracts.API.Contacts.Request.GetQuery(limit: limit, after: after, before: before))
    }

    public func create(
        email: String,
        firstName: String? = nil,
        lastName: String? = nil,
        unsubscribed: Bool? = nil,
        properties: [String: ResendContracts.API.Contacts.Request.Create.Properties?]? = nil,
        segments: [ResendContracts.API.Contacts.Request.Create.Segments]? = nil,
        topics: [ResendContracts.API.Contacts.Request.Create.Topics]? = nil,
        audienceId: String? = nil
    ) async throws(Resend.Failure) -> Resend.CreateContactResponseSuccess {
        try await self.contract.contacts.create(
            ResendContracts.API.Contacts.Request.Create(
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
}
