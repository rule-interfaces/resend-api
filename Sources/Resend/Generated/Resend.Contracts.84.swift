public import Form

extension Resend.Path {
    public struct Inbox: Sendable {
        let contract: Resend.API
        let inboxId: String
        public var agent: Resend.Path.Inbox.Agent { .init(contract: contract, inboxId: inboxId) }
        public var labels: Resend.Path.Inbox.Labels { .init(contract: contract, inboxId: inboxId) }
        public var threads: Resend.Path.Inbox.Threads { .init(contract: contract, inboxId: inboxId) }
        public var drafts: Resend.Path.Inbox.Drafts { .init(contract: contract, inboxId: inboxId) }
        public func label(_ labelId: String) -> Resend.Path.Inbox.Label { .init(contract: contract, inboxId: inboxId, labelId: labelId) }
        public func thread(_ threadId: String) -> Resend.Path.Inbox.Thread { .init(contract: contract, inboxId: inboxId, threadId: threadId) }
        public func draft(_ draftId: String) -> Resend.Path.Inbox.Draft { .init(contract: contract, inboxId: inboxId, draftId: draftId) }
        public func get() async throws(Resend.Failure) -> Resend.GetInboxResponseSuccess { try await self.contract.inboxes.get(inboxId: self.inboxId) }
        public func update(name: String? = nil, fromName: String? = nil) async throws(Resend.Failure) -> Resend.UpdateInboxResponseSuccess {
            try await self.contract.inboxes.update(inboxId: self.inboxId, Resend.API.Inboxes.Request.Update(name: name, fromName: fromName))
        }
        public func delete() async throws(Resend.Failure) -> Resend.RemoveInboxResponseSuccess { try await self.contract.inboxes.delete(inboxId: self.inboxId) }

        public struct Agent: Sendable {
            let contract: Resend.API
            let inboxId: String
            public func get() async throws(Resend.Failure) -> Resend.GetInboxAgentResponseSuccess { try await self.contract.inboxes.agent.get(inboxId: self.inboxId) }
            public func update(
                instructions: String? = nil,
                tone: Resend.API.Inboxes.Agent.Request.Update.Tone? = nil,
                actions: [Resend.API.Inboxes.Agent.Request.Update.Actions]? = nil
            ) async throws(Resend.Failure) -> Resend.UpdateInboxAgentResponseSuccess {
                try await self.contract.inboxes.agent.update(inboxId: self.inboxId, Resend.API.Inboxes.Agent.Request.Update(instructions: instructions, tone: tone, actions: actions))
            }
        }

        public struct Labels: Sendable {
            let contract: Resend.API
            let inboxId: String
            public func get() async throws(Resend.Failure) -> Resend.ListInboxLabelsResponseSuccess { try await self.contract.inboxes.labels.get(inboxId: self.inboxId) }
            public func create(name: String, color: String? = nil) async throws(Resend.Failure) -> Resend.CreateInboxLabelResponseSuccess {
                try await self.contract.inboxes.labels.create(inboxId: self.inboxId, Resend.API.Inboxes.Labels.Request.Create(name: name, color: color))
            }
        }

        public struct Threads: Sendable {
            let contract: Resend.API
            let inboxId: String
            public var search: Resend.Path.Inbox.Threads.Search { .init(contract: contract, inboxId: inboxId) }
            public func get(
                folders: Resend.Joined<Resend.API.Inboxes.Threads.Request.GetInboxIdQueryQuery.Folders>? = nil,
                labels: Resend.Joined<String>? = nil,
                read: Bool? = nil,
                limit: Int64? = nil,
                after: String? = nil,
                before: String? = nil
            ) async throws(Resend.Failure) -> Resend.ListInboxThreadsResponseSuccess {
                try await self.contract.inboxes.threads.get(
                    inboxId: self.inboxId,
                    Resend.API.Inboxes.Threads.Request.GetInboxIdQueryQuery(folders: folders, labels: labels, read: read, limit: limit, after: after, before: before)
                )
            }

            public struct Search: Sendable {
                let contract: Resend.API
                let inboxId: String
                public func get(
                    query: String? = nil,
                    from: Resend.Joined<String>? = nil,
                    to: Resend.Joined<String>? = nil,
                    cc: Resend.Joined<String>? = nil,
                    bcc: Resend.Joined<String>? = nil,
                    hasAttachment: Bool? = nil,
                    startDate: String? = nil,
                    endDate: String? = nil,
                    folders: Resend.Joined<Resend.API.Inboxes.Threads.Search.Request.GetQuery.Folders>? = nil,
                    labels: Resend.Joined<String>? = nil,
                    read: Bool? = nil,
                    limit: Int64? = nil,
                    after: String? = nil,
                    before: String? = nil
                ) async throws(Resend.Failure) -> Resend.SearchInboxThreadsResponseSuccess {
                    try await self.contract.inboxes.threads.search.get(
                        inboxId: self.inboxId,
                        Resend.API.Inboxes.Threads.Search.Request.GetQuery(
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
        }

        public struct Drafts: Sendable {
            let contract: Resend.API
            let inboxId: String
            public func get(limit: Int64? = nil, after: String? = nil, before: String? = nil) async throws(Resend.Failure) -> Resend.ListInboxDraftsResponseSuccess {
                try await self.contract.inboxes.drafts.get(inboxId: self.inboxId, Resend.API.Inboxes.Drafts.Request.GetInboxIdQueryQuery(limit: limit, after: after, before: before))
            }
            public func create(
                _ headers: Resend.API.Inboxes.Drafts.Request.CreateHeaders,
                _ request: Resend.API.Inboxes.Drafts.Request.Create
            ) async throws(Resend.Failure) -> Resend.CreateInboxDraftResponseSuccess { try await self.contract.inboxes.drafts.create(inboxId: self.inboxId, headers, request) }
        }

        public struct Label: Sendable {
            let contract: Resend.API
            let inboxId: String
            let labelId: String
            public func update(name: String? = nil, color: String? = nil) async throws(Resend.Failure) -> Resend.UpdateInboxLabelResponseSuccess {
                try await self.contract.inboxes.labels.update(inboxId: self.inboxId, labelId: self.labelId, Resend.API.Inboxes.Labels.Request.Update(name: name, color: color))
            }
            public func delete() async throws(Resend.Failure) -> Resend.RemoveInboxLabelResponseSuccess { try await self.contract.inboxes.labels.delete(inboxId: self.inboxId, labelId: self.labelId) }
        }

        public struct Thread: Sendable {
            let contract: Resend.API
            let inboxId: String
            let threadId: String
            public var labels: Resend.Path.Inbox.Thread.Labels { .init(contract: contract, inboxId: inboxId, threadId: threadId) }
            public var emails: Resend.Path.Inbox.Thread.Emails { .init(contract: contract, inboxId: inboxId, threadId: threadId) }
            public func label(_ labelId: String) -> Resend.Path.Inbox.Thread.Label { .init(contract: contract, inboxId: inboxId, threadId: threadId, labelId: labelId) }
            public func email(_ emailId: String) -> Resend.Path.Inbox.Thread.Email { .init(contract: contract, inboxId: inboxId, threadId: threadId, emailId: emailId) }
            public func get() async throws(Resend.Failure) -> Resend.GetInboxThreadResponseSuccess { try await self.contract.inboxes.threads.get(inboxId: self.inboxId, threadId: self.threadId) }
            public func update(read: Bool? = nil, folder: Resend.API.Inboxes.Threads.Request.Update.Folder? = nil) async throws(Resend.Failure) -> Resend.UpdateInboxThreadResponseSuccess {
                try await self.contract.inboxes.threads.update(inboxId: self.inboxId, threadId: self.threadId, Resend.API.Inboxes.Threads.Request.Update(read: read, folder: folder))
            }
            public func delete() async throws(Resend.Failure) -> Resend.RemoveInboxThreadResponseSuccess {
                try await self.contract.inboxes.threads.delete(inboxId: self.inboxId, threadId: self.threadId)
            }

            public struct Labels: Sendable {
                let contract: Resend.API
                let inboxId: String
                let threadId: String
                public func create(labels: [String]) async throws(Resend.Failure) -> Resend.AddInboxThreadLabelsResponseSuccess {
                    try await self.contract.inboxes.threads.labels.create(inboxId: self.inboxId, threadId: self.threadId, Resend.API.Inboxes.Threads.Labels.Request.Create(labels: labels))
                }
                public func replace(labels: [String]) async throws(Resend.Failure) -> Resend.SetInboxThreadLabelsResponseSuccess {
                    try await self.contract.inboxes.threads.labels.replace(inboxId: self.inboxId, threadId: self.threadId, Resend.API.Inboxes.Threads.Labels.Request.Replace(labels: labels))
                }
            }

            public struct Emails: Sendable {
                let contract: Resend.API
                let inboxId: String
                let threadId: String
                public func get(limit: Int64? = nil, after: String? = nil, before: String? = nil) async throws(Resend.Failure) -> Resend.ListInboxThreadEmailsResponseSuccess {
                    try await self.contract.inboxes.threads.emails.get(
                        inboxId: self.inboxId,
                        threadId: self.threadId,
                        Resend.API.Inboxes.Threads.Emails.Request.GetInboxIdThreadIdQueryQuery(limit: limit, after: after, before: before)
                    )
                }
            }

            public struct Label: Sendable {
                let contract: Resend.API
                let inboxId: String
                let threadId: String
                let labelId: String
                public func delete() async throws(Resend.Failure) -> Resend.RemoveInboxThreadLabelResponseSuccess {
                    try await self.contract.inboxes.threads.labels.delete(inboxId: self.inboxId, threadId: self.threadId, labelId: self.labelId)
                }
            }

            public struct Email: Sendable {
                let contract: Resend.API
                let inboxId: String
                let threadId: String
                let emailId: String
                public func get() async throws(Resend.Failure) -> Resend.GetInboxThreadEmailResponseSuccess {
                    try await self.contract.inboxes.threads.emails.get(inboxId: self.inboxId, threadId: self.threadId, emailId: self.emailId)
                }
                public func reply(
                    _ headers: Resend.API.Inboxes.Threads.Emails.Request.ReplyHeaders,
                    _ request: Resend.API.Inboxes.Threads.Emails.Request.Reply
                ) async throws(Resend.Failure) -> Resend.ReplyInboxThreadEmailResponseSuccess {
                    try await self.contract.inboxes.threads.emails.reply(inboxId: self.inboxId, threadId: self.threadId, emailId: self.emailId, headers, request)
                }
                public func forward(
                    _ headers: Resend.API.Inboxes.Threads.Emails.Request.ForwardHeaders,
                    _ request: Resend.API.Inboxes.Threads.Emails.Request.Forward
                ) async throws(Resend.Failure) -> Resend.ForwardInboxThreadEmailResponseSuccess {
                    try await self.contract.inboxes.threads.emails.forward(inboxId: self.inboxId, threadId: self.threadId, emailId: self.emailId, headers, request)
                }
            }
        }

        public struct Draft: Sendable {
            let contract: Resend.API
            let inboxId: String
            let draftId: String
            public func get() async throws(Resend.Failure) -> Resend.GetInboxDraftResponseSuccess { try await self.contract.inboxes.drafts.get(inboxId: self.inboxId, draftId: self.draftId) }
            public func update(
                to: Resend.API.Inboxes.Drafts.Request.Update.To? = nil,
                cc: Resend.API.Inboxes.Drafts.Request.Update.Cc? = nil,
                bcc: Resend.API.Inboxes.Drafts.Request.Update.Bcc? = nil,
                subject: String? = nil,
                html: String? = nil,
                text: String? = nil,
                attachments: [Resend.InboxDraftAttachmentInput]? = nil
            ) async throws(Resend.Failure) -> Resend.UpdateInboxDraftResponseSuccess {
                try await self.contract.inboxes.drafts.update(
                    inboxId: self.inboxId,
                    draftId: self.draftId,
                    Resend.API.Inboxes.Drafts.Request.Update(to: to, cc: cc, bcc: bcc, subject: subject, html: html, text: text, attachments: attachments)
                )
            }
            public func delete() async throws(Resend.Failure) -> Resend.RemoveInboxDraftResponseSuccess { try await self.contract.inboxes.drafts.delete(inboxId: self.inboxId, draftId: self.draftId) }
            public func send(
                _ headers: Resend.API.Inboxes.Drafts.Request.SendHeaders,
                _ request: Resend.API.Inboxes.Drafts.Request.Send
            ) async throws(Resend.Failure) -> Resend.SendInboxDraftResponseSuccess { try await self.contract.inboxes.drafts.send(inboxId: self.inboxId, draftId: self.draftId, headers, request) }
        }
    }
}
