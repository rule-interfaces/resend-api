public import Resend_Types

extension Resend.Path.Templates {
    public struct Item: Sendable {
        package let contract: ResendContracts.API
        package let id: String
    }
}

extension Resend.Path.Templates {
    public func callAsFunction(_ id: String) -> Resend.Path.Templates.Item { .init(contract: contract, id: id) }
}

extension Resend.Path.Templates.Item {
    public func get() async throws(Resend.Failure) -> Resend.Template { try await self.contract.templates.get(id: self.id) }

    public func update(
        name: String? = nil,
        alias: String? = nil,
        from: String? = nil,
        subject: String? = nil,
        replyTo: [String]? = nil,
        html: String? = nil,
        text: String? = nil,
        variables: [Resend.TemplateVariableInput]? = nil
    ) async throws(Resend.Failure) -> Resend.UpdateTemplateResponseSuccess {
        try await self.contract.templates.update(
            id: self.id,
            ResendContracts.API.Templates.Request.Update(name: name, alias: alias, from: from, subject: subject, replyTo: replyTo, html: html, text: text, variables: variables)
        )
    }

    public func delete() async throws(Resend.Failure) -> Resend.RemoveTemplateResponseSuccess { try await self.contract.templates.delete(id: self.id) }

    public func publish() async throws(Resend.Failure) -> Resend.PublishTemplateResponseSuccess { try await self.contract.templates.publish(id: self.id) }

    public func duplicate() async throws(Resend.Failure) -> Resend.DuplicateTemplateResponseSuccess { try await self.contract.templates.duplicate(id: self.id) }
}
