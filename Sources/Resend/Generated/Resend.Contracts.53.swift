public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Resend {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var emails: Resend.API.Emails { get }
            var domains: Resend.API.Domains { get }
            var apiKeys: Resend.API.ApiKeys { get }
            var oauth: Resend.API.Oauth { get }
            var securityChecks: Resend.API.SecurityChecks { get }
            var templates: Resend.API.Templates { get }
            var audiences: Resend.API.Audiences { get }
            var contacts: Resend.API.Contacts { get }
            var broadcasts: Resend.API.Broadcasts { get }
            var webhooks: Resend.API.Webhooks { get }
            var segments: Resend.API.Segments { get }
            var topics: Resend.API.Topics { get }
            var contactProperties: Resend.API.ContactProperties { get }
            var logs: Resend.API.Logs { get }
            var automations: Resend.API.Automations { get }
            var events: Resend.API.Events { get }
            var suppressions: Resend.API.Suppressions { get }
            var usage: Resend.API.Usage { get }
            var inboxes: Resend.API.Inboxes { get }
        }
    }
}

extension Resend.API: HTTP.Interface {}
