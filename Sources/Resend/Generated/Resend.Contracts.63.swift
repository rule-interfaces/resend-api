extension Resend.Path {
    public struct Broadcasts: Sendable {
        let contract: Resend.API
        public func callAsFunction(_ id: String) -> Resend.Path.Broadcasts.Item { .init(contract: contract, id: id) }
        public func get(limit: Int64? = nil, after: String? = nil, before: String? = nil) async throws(Resend.Failure) -> Resend.ListBroadcastsResponseSuccess {
            try await self.contract.broadcasts.get(Resend.API.Broadcasts.Request.GetQueryQuery(limit: limit, after: after, before: before))
        }
        public func create(
            segmentId: String,
            from: String,
            subject: String,
            name: String? = nil,
            audienceId: String? = nil,
            replyTo: [String]? = nil,
            previewText: String? = nil,
            html: String? = nil,
            text: String? = nil,
            topicId: String? = nil,
            send: Bool? = nil,
            scheduledAt: String? = nil
        ) async throws(Resend.Failure) -> Resend.CreateBroadcastResponseSuccess {
            try await self.contract.broadcasts.create(
                Resend.API.Broadcasts.Request.Create(
                    segmentId: segmentId,
                    from: from,
                    subject: subject,
                    name: name,
                    audienceId: audienceId,
                    replyTo: replyTo,
                    previewText: previewText,
                    html: html,
                    text: text,
                    topicId: topicId,
                    send: send,
                    scheduledAt: scheduledAt
                )
            )
        }

        public struct Item: Sendable {
            let contract: Resend.API
            let id: String
            public var recipients: Resend.Path.Broadcasts.Item.Recipients { .init(contract: contract, id: id) }
            public var clickedLinks: Resend.Path.Broadcasts.Item.ClickedLinks { .init(contract: contract, id: id) }
            public func get() async throws(Resend.Failure) -> Resend.GetBroadcastResponseSuccess { try await self.contract.broadcasts.get(id: self.id) }
            public func update(
                name: String? = nil,
                audienceId: String? = nil,
                segmentId: String? = nil,
                from: String? = nil,
                subject: String? = nil,
                replyTo: [String]? = nil,
                previewText: String? = nil,
                html: String? = nil,
                text: String? = nil,
                topicId: String? = nil
            ) async throws(Resend.Failure) -> Resend.UpdateBroadcastResponseSuccess {
                try await self.contract.broadcasts.update(
                    id: self.id,
                    Resend.API.Broadcasts.Request.Update(
                        name: name,
                        audienceId: audienceId,
                        segmentId: segmentId,
                        from: from,
                        subject: subject,
                        replyTo: replyTo,
                        previewText: previewText,
                        html: html,
                        text: text,
                        topicId: topicId
                    )
                )
            }
            public func delete() async throws(Resend.Failure) -> Resend.RemoveBroadcastResponseSuccess { try await self.contract.broadcasts.delete(id: self.id) }
            public func send(scheduledAt: String? = nil) async throws(Resend.Failure) -> Resend.SendBroadcastResponseSuccess {
                try await self.contract.broadcasts.send(id: self.id, Resend.API.Broadcasts.Request.Send(scheduledAt: scheduledAt))
            }
            public func cancel() async throws(Resend.Failure) -> Resend.CancelBroadcastResponseSuccess { try await self.contract.broadcasts.cancel(id: self.id) }
            public func duplicate() async throws(Resend.Failure) -> Resend.DuplicateBroadcastResponseSuccess { try await self.contract.broadcasts.duplicate(id: self.id) }

            public struct Recipients: Sendable {
                let contract: Resend.API
                let id: String
                public func get(
                    type: Resend.API.Broadcasts.Recipients.Request.GetQuery.TypeValue,
                    email: String? = nil,
                    bounceType: Resend.API.Broadcasts.Recipients.Request.GetQuery.BounceType? = nil,
                    limit: Int64? = nil,
                    after: String? = nil,
                    before: String? = nil
                ) async throws(Resend.Failure) -> Resend.ListBroadcastRecipientsResponseSuccess {
                    try await self.contract.broadcasts.recipients.get(
                        id: self.id,
                        Resend.API.Broadcasts.Recipients.Request.GetQuery(type: type, email: email, bounceType: bounceType, limit: limit, after: after, before: before)
                    )
                }
            }

            public struct ClickedLinks: Sendable {
                let contract: Resend.API
                let id: String
                public func get(limit: Int64? = nil, after: String? = nil, before: String? = nil) async throws(Resend.Failure) -> Resend.ListBroadcastClickedLinksResponseSuccess {
                    try await self.contract.broadcasts.clickedLinks.get(id: self.id, Resend.API.Broadcasts.ClickedLinks.Request.GetQuery(limit: limit, after: after, before: before))
                }
            }
        }
    }
}
