public import Coder
public import Form
public import Form_IETF_RFC_4122
public import IETF_RFC_9562
public import Resend_Types

extension Resend.Path.Inbox {
    public struct Threads: Sendable {
        package let contract: ResendContracts.API
        package let inboxId: String
    }
}

extension Resend.Path.Inbox {
    public var threads: Resend.Path.Inbox.Threads { .init(contract: contract, inboxId: inboxId) }
}

extension Resend.Path.Inbox.Threads {
    public func get(
        folders: Resend.Joined<ResendContracts.API.Inboxes.Threads.Request.GetInboxIdQuery.Folders>? = nil,
        labels: Resend.Joined<Coder::Coder.Text<IETF.RFC.`9562`.UUID>>? = nil,
        read: Bool? = nil,
        limit: Int64? = nil,
        after: String? = nil,
        before: String? = nil
    ) async throws(Resend.Failure) -> Resend.ListInboxThreadsResponseSuccess {
        try await self.contract.inboxes.threads.get(
            inboxId: self.inboxId,
            ResendContracts.API.Inboxes.Threads.Request.GetInboxIdQuery(folders: folders, labels: labels, read: read, limit: limit, after: after, before: before)
        )
    }
}
