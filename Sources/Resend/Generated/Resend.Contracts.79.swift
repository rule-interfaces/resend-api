extension Resend.Path {
    public struct Webhook: Sendable {
        let contract: Resend.API
        let webhookId: String
        public var signingSecret: Resend.Path.Webhook.SigningSecret { .init(contract: contract, webhookId: webhookId) }
        public var events: Resend.Path.Webhook.Events { .init(contract: contract, webhookId: webhookId) }
        public func event(_ eventId: String) -> Resend.Path.Webhook.Event { .init(contract: contract, webhookId: webhookId, eventId: eventId) }
        public func get() async throws(Resend.Failure) -> Resend.GetWebhookResponse { try await self.contract.webhooks.get(webhookId: self.webhookId) }
        public func update(endpoint: String? = nil, events: [String]? = nil, status: Resend.API.Webhooks.Request.Update.Status? = nil) async throws(Resend.Failure) -> Resend.UpdateWebhookResponse {
            try await self.contract.webhooks.update(webhookId: self.webhookId, Resend.API.Webhooks.Request.Update(endpoint: endpoint, events: events, status: status))
        }
        public func delete() async throws(Resend.Failure) -> Resend.DeleteWebhookResponse { try await self.contract.webhooks.delete(webhookId: self.webhookId) }

        public struct SigningSecret: Sendable {
            let contract: Resend.API
            let webhookId: String
            public var rotate: Resend.Path.Webhook.SigningSecret.Rotate { .init(contract: contract, webhookId: webhookId) }

            public struct Rotate: Sendable {
                let contract: Resend.API
                let webhookId: String
                public func create() async throws(Resend.Failure) -> Resend.RotateWebhookSigningSecretResponse {
                    try await self.contract.webhooks.signingSecret.rotate.create(webhookId: self.webhookId)
                }
            }
        }

        public struct Events: Sendable {
            let contract: Resend.API
            let webhookId: String
            public func get(limit: Int64? = nil, after: String? = nil) async throws(Resend.Failure) -> Resend.ListWebhookEventsResponse {
                try await self.contract.webhooks.events.get(webhookId: self.webhookId, Resend.API.Webhooks.Events.Request.GetWebhookIdQueryQuery(limit: limit, after: after))
            }
        }

        public struct Event: Sendable {
            let contract: Resend.API
            let webhookId: String
            let eventId: String
            public var attempts: Resend.Path.Webhook.Event.Attempts { .init(contract: contract, webhookId: webhookId, eventId: eventId) }
            public func get() async throws(Resend.Failure) -> Resend.GetWebhookEventResponse { try await self.contract.webhooks.events.get(webhookId: self.webhookId, eventId: self.eventId) }
            public func replay() async throws(Resend.Failure) -> Resend.ReplayWebhookEventResponse { try await self.contract.webhooks.events.replay(webhookId: self.webhookId, eventId: self.eventId) }

            public struct Attempts: Sendable {
                let contract: Resend.API
                let webhookId: String
                let eventId: String
                public func get(limit: Int64? = nil, after: String? = nil) async throws(Resend.Failure) -> Resend.ListWebhookEventAttemptsResponse {
                    try await self.contract.webhooks.events.attempts.get(
                        webhookId: self.webhookId,
                        eventId: self.eventId,
                        Resend.API.Webhooks.Events.Attempts.Request.GetQuery(limit: limit, after: after)
                    )
                }
            }
        }
    }
}
