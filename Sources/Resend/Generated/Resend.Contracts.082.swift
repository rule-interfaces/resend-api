public import Coder
public import IETF_RFC_9562
public import Resend_Types

extension Resend.Path {
    public struct Webhooks: Sendable {
        package let contract: ResendContracts.API
    }
}

extension Resend.Path {
    public var webhooks: Resend.Path.Webhooks { .init(contract: contract) }
}

extension Resend.Path.Webhooks {
    public func get(
        limit: Int64? = nil,
        after: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        before: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Resend.Failure) -> Resend.ListWebhooksResponse {
        try await self.contract.webhooks.get(ResendContracts.API.Webhooks.Request.GetQuery(limit: limit, after: after, before: before))
    }

    public func create(endpoint: String, events: [String]) async throws(Resend.Failure) -> Resend.CreateWebhookResponse {
        try await self.contract.webhooks.create(ResendContracts.API.Webhooks.Request.Create(endpoint: endpoint, events: events))
    }
}
