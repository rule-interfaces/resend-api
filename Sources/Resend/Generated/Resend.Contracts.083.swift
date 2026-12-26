public import JSON
public import Resend_Types

extension Resend.Path {
    public struct Segments: Sendable {
        package let contract: ResendContracts.API
    }
}

extension Resend.Path {
    public var segments: Resend.Path.Segments { .init(contract: contract) }
}

extension Resend.Path.Segments {
    public func get(limit: Int64? = nil, after: String? = nil, before: String? = nil) async throws(Resend.Failure) -> Resend.ListSegmentsResponseSuccess {
        try await self.contract.segments.get(ResendContracts.API.Segments.Request.GetQuery(limit: limit, after: after, before: before))
    }

    public func create(name: String, audienceId: String? = nil, filter: JSON? = nil) async throws(Resend.Failure) -> Resend.CreateSegmentResponseSuccess {
        try await self.contract.segments.create(ResendContracts.API.Segments.Request.Create(name: name, audienceId: audienceId, filter: filter))
    }
}
