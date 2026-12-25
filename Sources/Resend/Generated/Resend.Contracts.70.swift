public import JSON

extension Resend.Path {
    public struct Events: Sendable {
        let contract: Resend.API
        public var send: Resend.Path.Events.Send { .init(contract: contract) }
        public func get(limit: Int64? = nil, after: String? = nil, before: String? = nil) async throws(Resend.Failure) -> Resend.ListEventsResponse {
            try await self.contract.events.get(Resend.API.Events.Request.GetQueryQuery(limit: limit, after: after, before: before))
        }
        public func create(name: String, schema: JSON? = nil) async throws(Resend.Failure) -> Resend.CreateEventResponse {
            try await self.contract.events.create(Resend.API.Events.Request.Create(name: name, schema: schema))
        }

        public struct Send: Sendable {
            let contract: Resend.API
            public func create(_ headers: Resend.API.Events.Send.Request.CreateHeaders, _ request: Resend.API.Events.Send.Request.Create) async throws(Resend.Failure) -> Resend.SendEventResponse {
                try await self.contract.events.send.create(headers, request)
            }
        }
    }
}
