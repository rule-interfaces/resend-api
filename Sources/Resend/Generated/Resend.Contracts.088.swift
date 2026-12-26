public import Resend_Types

extension Resend.Path {
    public struct ContactProperties: Sendable {
        package let contract: ResendContracts.API
    }
}

extension Resend.Path {
    public var contactProperties: Resend.Path.ContactProperties { .init(contract: contract) }
}

extension Resend.Path.ContactProperties {
    public func get(limit: Int64? = nil, after: String? = nil, before: String? = nil) async throws(Resend.Failure) -> Resend.ListContactPropertiesResponseSuccess {
        try await self.contract.contactProperties.get(ResendContracts.API.ContactProperties.Request.GetQuery(limit: limit, after: after, before: before))
    }

    public func create(
        key: String,
        type: ResendContracts.API.ContactProperties.Request.Create.TypeValue,
        fallbackValue: ResendContracts.API.ContactProperties.Request.Create.FallbackValue? = nil
    ) async throws(Resend.Failure) -> Resend.CreateContactPropertyResponseSuccess {
        try await self.contract.contactProperties.create(ResendContracts.API.ContactProperties.Request.Create(key: key, type: type, fallbackValue: fallbackValue))
    }
}
