public import Resend_Types

extension Resend.Path.Segments {
    public struct Item: Sendable {
        package let contract: ResendContracts.API
        package let id: String
    }
}

extension Resend.Path.Segments {
    public func callAsFunction(_ id: String) -> Resend.Path.Segments.Item { .init(contract: contract, id: id) }
}

extension Resend.Path.Segments.Item {
    public func get() async throws(Resend.Failure) -> Resend.GetSegmentResponseSuccess { try await self.contract.segments.get(id: self.id) }

    public func update(name: String) async throws(Resend.Failure) -> Resend.UpdateSegmentResponseSuccess {
        try await self.contract.segments.update(id: self.id, ResendContracts.API.Segments.Request.Update(name: name))
    }

    public func delete() async throws(Resend.Failure) -> Resend.RemoveSegmentResponseSuccess { try await self.contract.segments.delete(id: self.id) }
}
