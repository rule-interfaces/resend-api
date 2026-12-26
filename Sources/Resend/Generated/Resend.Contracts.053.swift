public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ResendContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var emails: ResendContracts.API.Emails { get }
            var domains: ResendContracts.API.Domains { get }
            var apiKeys: ResendContracts.API.ApiKeys { get }
            var oauth: ResendContracts.API.Oauth { get }
            var securityChecks: ResendContracts.API.SecurityChecks { get }
            var templates: ResendContracts.API.Templates { get }
            var audiences: ResendContracts.API.Audiences { get }
            var contacts: ResendContracts.API.Contacts { get }
            var broadcasts: ResendContracts.API.Broadcasts { get }
            var webhooks: ResendContracts.API.Webhooks { get }
            var segments: ResendContracts.API.Segments { get }
            var topics: ResendContracts.API.Topics { get }
            var contactProperties: ResendContracts.API.ContactProperties { get }
            var logs: ResendContracts.API.Logs { get }
            var automations: ResendContracts.API.Automations { get }
            var events: ResendContracts.API.Events { get }
            var suppressions: ResendContracts.API.Suppressions { get }
            var usage: ResendContracts.API.Usage { get }
            var inboxes: ResendContracts.API.Inboxes { get }
        }
    }
}

extension ResendContracts.API: HTTP.Interface {}
