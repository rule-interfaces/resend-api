public import Resend_Types

extension Resend.Path {
    public struct Templates: Sendable {
        package let contract: ResendContracts.API
    }
}

extension Resend.Path {
    public var templates: Resend.Path.Templates { .init(contract: contract) }
}

extension Resend.Path.Templates {
    public func get(limit: Int64? = nil, after: String? = nil, before: String? = nil) async throws(Resend.Failure) -> Resend.ListTemplatesResponseSuccess {
        try await self.contract.templates.get(ResendContracts.API.Templates.Request.GetQuery(limit: limit, after: after, before: before))
    }

    public func create(
        name: String,
        html: String,
        alias: String? = nil,
        from: String? = nil,
        subject: String? = nil,
        replyTo: [String]? = nil,
        text: String? = nil,
        variables: [Resend.TemplateVariableInput]? = nil
    ) async throws(Resend.Failure) -> Resend.CreateTemplateResponseSuccess {
        try await self.contract.templates.create(
            ResendContracts.API.Templates.Request.Create(name: name, html: html, alias: alias, from: from, subject: subject, replyTo: replyTo, text: text, variables: variables)
        )
    }
}
