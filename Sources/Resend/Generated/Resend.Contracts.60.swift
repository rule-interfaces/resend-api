extension Resend.Path {
    public struct Templates: Sendable {
        let contract: Resend.API
        public func callAsFunction(_ id: String) -> Resend.Path.Templates.Item { .init(contract: contract, id: id) }
        public func get(limit: Int64? = nil, after: String? = nil, before: String? = nil) async throws(Resend.Failure) -> Resend.ListTemplatesResponseSuccess {
            try await self.contract.templates.get(Resend.API.Templates.Request.GetQueryQuery(limit: limit, after: after, before: before))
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
                Resend.API.Templates.Request.Create(name: name, html: html, alias: alias, from: from, subject: subject, replyTo: replyTo, text: text, variables: variables)
            )
        }

        public struct Item: Sendable {
            let contract: Resend.API
            let id: String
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
                    Resend.API.Templates.Request.Update(name: name, alias: alias, from: from, subject: subject, replyTo: replyTo, html: html, text: text, variables: variables)
                )
            }
            public func delete() async throws(Resend.Failure) -> Resend.RemoveTemplateResponseSuccess { try await self.contract.templates.delete(id: self.id) }
            public func publish() async throws(Resend.Failure) -> Resend.PublishTemplateResponseSuccess { try await self.contract.templates.publish(id: self.id) }
            public func duplicate() async throws(Resend.Failure) -> Resend.DuplicateTemplateResponseSuccess { try await self.contract.templates.duplicate(id: self.id) }
        }
    }
}
