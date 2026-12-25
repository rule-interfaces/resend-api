public import Form

extension Resend.Path {
    public struct Emails: Sendable {
        let contract: Resend.API
        public var batch: Resend.Path.Emails.Batch { .init(contract: contract) }
        public var receiving: Resend.Path.Emails.Receiving { .init(contract: contract) }
        public var metrics: Resend.Path.Emails.Metrics { .init(contract: contract) }
        public func email(_ emailId: String) -> Resend.Path.Emails.Email { .init(contract: contract, emailId: emailId) }
        public func get(limit: Int64? = nil, after: String? = nil, before: String? = nil) async throws(Resend.Failure) -> Resend.ListEmailsResponse {
            try await self.contract.emails.get(Resend.API.Emails.Request.GetQueryQuery(limit: limit, after: after, before: before))
        }
        public func create(_ headers: Resend.API.Emails.Request.CreateHeaders, _ request: Resend.API.Emails.Request.Create) async throws(Resend.Failure) -> Resend.SendEmailResponse {
            try await self.contract.emails.create(headers, request)
        }

        public struct Batch: Sendable {
            let contract: Resend.API
            public func create(_ headers: Resend.API.Emails.Batch.Request.CreateHeaders, _ request: [Resend.SendEmailRequest]) async throws(Resend.Failure) -> Resend.CreateBatchEmailsResponse {
                try await self.contract.emails.batch.create(headers, request)
            }
        }

        public struct Receiving: Sendable {
            let contract: Resend.API
            public func get(
                limit: Int64? = nil,
                after: String? = nil,
                before: String? = nil,
                to: Resend.Joined<String>? = nil,
                startDate: String? = nil,
                endDate: String? = nil
            ) async throws(Resend.Failure) -> Resend.ListReceivedEmailsResponse {
                try await self.contract.emails.receiving.get(
                    Resend.API.Emails.Receiving.Request.GetQueryQuery(limit: limit, after: after, before: before, to: to, startDate: startDate, endDate: endDate)
                )
            }
        }

        public struct Metrics: Sendable {
            let contract: Resend.API
            public func get(
                startDate: String? = nil,
                endDate: String? = nil,
                timezone: String? = nil,
                granularity: Resend.API.Emails.Metrics.Request.GetQuery.Granularity? = nil,
                metrics: Resend.Joined<Resend.API.Emails.Metrics.Request.GetQuery.Metrics>? = nil,
                dimensions: Resend.Joined<Resend.API.Emails.Metrics.Request.GetQuery.Dimensions>? = nil,
                domainId: Resend.Joined<String>? = nil,
                emailId: Resend.Joined<String>? = nil,
                broadcastId: Resend.Joined<String>? = nil
            ) async throws(Resend.Failure) -> Resend.GetEmailsMetricsResponse {
                try await self.contract.emails.metrics.get(
                    Resend.API.Emails.Metrics.Request.GetQuery(
                        startDate: startDate,
                        endDate: endDate,
                        timezone: timezone,
                        granularity: granularity,
                        metrics: metrics,
                        dimensions: dimensions,
                        domainId: domainId,
                        emailId: emailId,
                        broadcastId: broadcastId
                    )
                )
            }
        }

        public struct Email: Sendable {
            let contract: Resend.API
            let emailId: String
            public var attachments: Resend.Path.Emails.Email.Attachments { .init(contract: contract, emailId: emailId) }
            public func attachment(_ attachmentId: String) -> Resend.Path.Emails.Email.Attachment { .init(contract: contract, emailId: emailId, attachmentId: attachmentId) }
            public func get(htmlFormat: Resend.API.Emails.Receiving.Request.GetEmailIdQuery.HtmlFormat? = nil) async throws(Resend.Failure) -> Resend.GetReceivedEmailResponse {
                try await self.contract.emails.receiving.get(emailId: self.emailId, Resend.API.Emails.Receiving.Request.GetEmailIdQuery(htmlFormat: htmlFormat))
            }

            public struct Attachments: Sendable {
                let contract: Resend.API
                let emailId: String
                public func get(limit: Int64? = nil, after: String? = nil, before: String? = nil) async throws(Resend.Failure) -> Resend.ListAttachmentsResponse {
                    try await self.contract.emails.receiving.attachments.get(
                        emailId: self.emailId,
                        Resend.API.Emails.Receiving.Attachments.Request.GetEmailIdQueryQuery(limit: limit, after: after, before: before)
                    )
                }
            }

            public struct Attachment: Sendable {
                let contract: Resend.API
                let emailId: String
                let attachmentId: String
                public func get() async throws(Resend.Failure) -> Resend.RetrievedAttachment {
                    try await self.contract.emails.receiving.attachments.get(emailId: self.emailId, attachmentId: self.attachmentId)
                }
            }
        }
    }
}
