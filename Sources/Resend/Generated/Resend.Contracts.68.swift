extension Resend.Path {
    public struct Logs: Sendable {
        let contract: Resend.API
        public func get(limit: Int64? = nil, after: String? = nil, before: String? = nil) async throws(Resend.Failure) -> Resend.ListLogsResponse {
            try await self.contract.logs.get(Resend.API.Logs.Request.GetQueryQuery(limit: limit, after: after, before: before))
        }
    }
}
