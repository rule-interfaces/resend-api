public import Coder
public import Form
public import Form_IETF_RFC_4122
public import IETF_RFC_9562
public import Resend_Types

extension Resend.Path.Inbox.Threads {
    public struct Search: Sendable {
        package let contract: ResendContracts.API
        package let inboxId: String
    }
}

extension Resend.Path.Inbox.Threads {
    public var search: Resend.Path.Inbox.Threads.Search { .init(contract: contract, inboxId: inboxId) }
}

extension Resend.Path.Inbox.Threads.Search {
    public func get(
        query: String? = nil,
        from: Resend.Joined<String>? = nil,
        to: Resend.Joined<String>? = nil,
        cc: Resend.Joined<String>? = nil,
        bcc: Resend.Joined<String>? = nil,
        hasAttachment: Bool? = nil,
        startDate: String? = nil,
        endDate: String? = nil,
        folders: Resend.Joined<ResendContracts.API.Inboxes.Threads.Search.Request.GetQuery.Folders>? = nil,
        labels: Resend.Joined<Coder::Coder.Text<IETF.RFC.`9562`.UUID>>? = nil,
        read: Bool? = nil,
        limit: Int64? = nil,
        after: String? = nil,
        before: String? = nil
    ) async throws(Resend.Failure) -> Resend.SearchInboxThreadsResponseSuccess {
        try await self.contract.inboxes.threads.search.get(
            inboxId: self.inboxId,
            ResendContracts.API.Inboxes.Threads.Search.Request.GetQuery(
                query: query,
                from: from,
                to: to,
                cc: cc,
                bcc: bcc,
                hasAttachment: hasAttachment,
                startDate: startDate,
                endDate: endDate,
                folders: folders,
                labels: labels,
                read: read,
                limit: limit,
                after: after,
                before: before
            )
        )
    }
}
