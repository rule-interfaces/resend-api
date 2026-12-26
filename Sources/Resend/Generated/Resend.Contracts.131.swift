public import HTTP
public import HTTP_Router_Reply
public import Resend_Types

extension Resend.Path.Inbox {
    public struct Drafts: Sendable {
        package let contract: ResendContracts.API
        package let inboxId: String
    }
}

extension Resend.Path.Inbox {
    public var drafts: Resend.Path.Inbox.Drafts { .init(contract: contract, inboxId: inboxId) }
}

extension Resend.Path.Inbox.Drafts {
    public func get(limit: Int64? = nil, after: String? = nil, before: String? = nil) async throws(Resend.Failure) -> Resend.ListInboxDraftsResponseSuccess {
        try await self.contract.inboxes.drafts.get(inboxId: self.inboxId, ResendContracts.API.Inboxes.Drafts.Request.GetInboxIdQuery(limit: limit, after: after, before: before))
    }

    public func create(
        _ headers: ResendContracts.API.Inboxes.Drafts.Request.CreateHeaders,
        _ request: ResendContracts.API.Inboxes.Drafts.Request.Create
    ) async throws(Resend.Failure) -> Resend.CreateInboxDraftResponseSuccess {
        try await self.contract.inboxes.drafts.create(inboxId: self.inboxId, headers, request).body
    }

    public func createReply(
        _ headers: ResendContracts.API.Inboxes.Drafts.Request.CreateHeaders,
        _ request: ResendContracts.API.Inboxes.Drafts.Request.Create
    ) async throws(Resend.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Resend.CreateInboxDraftResponseSuccess> {
        try await self.contract.inboxes.drafts.create(inboxId: self.inboxId, headers, request)
    }
}
