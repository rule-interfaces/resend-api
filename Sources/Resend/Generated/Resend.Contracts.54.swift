extension Resend {
    public struct Path: Sendable {
        let contract: Resend.API
        public var emails: Resend.Path.Emails { .init(contract: contract) }
        public var domains: Resend.Path.Domains { .init(contract: contract) }
        public var apiKeys: Resend.Path.ApiKeys { .init(contract: contract) }
        public var oauth: Resend.Path.Oauth { .init(contract: contract) }
        public var securityChecks: Resend.Path.SecurityChecks { .init(contract: contract) }
        public var templates: Resend.Path.Templates { .init(contract: contract) }
        public var audiences: Resend.Path.Audiences { .init(contract: contract) }
        public var contacts: Resend.Path.Contacts { .init(contract: contract) }
        public var broadcasts: Resend.Path.Broadcasts { .init(contract: contract) }
        public var webhooks: Resend.Path.Webhooks { .init(contract: contract) }
        public var segments: Resend.Path.Segments { .init(contract: contract) }
        public var topics: Resend.Path.Topics { .init(contract: contract) }
        public var contactProperties: Resend.Path.ContactProperties { .init(contract: contract) }
        public var logs: Resend.Path.Logs { .init(contract: contract) }
        public var automations: Resend.Path.Automations { .init(contract: contract) }
        public var events: Resend.Path.Events { .init(contract: contract) }
        public var suppressions: Resend.Path.Suppressions { .init(contract: contract) }
        public var usage: Resend.Path.Usage { .init(contract: contract) }
        public var inboxes: Resend.Path.Inboxes { .init(contract: contract) }
        public func email(_ emailId: String) -> Resend.Path.Email { .init(contract: contract, emailId: emailId) }
        public func domain(_ domainId: String) -> Resend.Path.Domain { .init(contract: contract, domainId: domainId) }
        public func apiKey(_ apiKeyId: String) -> Resend.Path.ApiKey { .init(contract: contract, apiKeyId: apiKeyId) }
        public func securityCheck(_ securityCheckId: String) -> Resend.Path.SecurityCheck { .init(contract: contract, securityCheckId: securityCheckId) }
        public func contact(_ contactId: String) -> Resend.Path.Contact { .init(contract: contract, contactId: contactId) }
        public func webhook(_ webhookId: String) -> Resend.Path.Webhook { .init(contract: contract, webhookId: webhookId) }
        public func log(_ logId: String) -> Resend.Path.Log { .init(contract: contract, logId: logId) }
        public func automation(_ automationId: String) -> Resend.Path.Automation { .init(contract: contract, automationId: automationId) }
        public func identifier(_ identifier: String) -> Resend.Path.Identifier { .init(contract: contract, identifier: identifier) }
        public func suppression(_ suppression: String) -> Resend.Path.Suppression { .init(contract: contract, suppression: suppression) }
        public func inbox(_ inboxId: String) -> Resend.Path.Inbox { .init(contract: contract, inboxId: inboxId) }

        public init(_ api: Resend.API) { contract = api }
    }
}
