public import Resend_Types

extension Resend.Path {
    public struct Logs: Sendable {
        package let contract: ResendContracts.API
    }
}

extension Resend.Path {
    public var logs: Resend.Path.Logs { .init(contract: contract) }
}

extension Resend.Path.Logs {
    public func get(limit: Int64? = nil, after: String? = nil, before: String? = nil) async throws(Resend.Failure) -> Resend.ListLogsResponse {
        try await self.contract.logs.get(ResendContracts.API.Logs.Request.GetQuery(limit: limit, after: after, before: before))
    }
}
