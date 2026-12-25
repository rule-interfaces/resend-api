extension Resend.Path {
    public struct Suppressions: Sendable {
        let contract: Resend.API
        public var batch: Resend.Path.Suppressions.Batch { .init(contract: contract) }
        public func get(
            origin: Resend.API.Suppressions.Request.GetQueryQuery.Origin? = nil,
            limit: Int64? = nil,
            after: String? = nil,
            before: String? = nil
        ) async throws(Resend.Failure) -> Resend.ListSuppressionsResponseSuccess {
            try await self.contract.suppressions.get(Resend.API.Suppressions.Request.GetQueryQuery(origin: origin, limit: limit, after: after, before: before))
        }
        public func create(email: String) async throws(Resend.Failure) -> Resend.CreateSuppressionResponseSuccess {
            try await self.contract.suppressions.create(Resend.API.Suppressions.Request.Create(email: email))
        }

        public struct Batch: Sendable {
            let contract: Resend.API
            public var add: Resend.Path.Suppressions.Batch.Add { .init(contract: contract) }
            public var remove: Resend.Path.Suppressions.Batch.Remove { .init(contract: contract) }

            public struct Add: Sendable {
                let contract: Resend.API
                public func create(emails: [String]) async throws(Resend.Failure) -> Resend.BatchAddSuppressionsResponseSuccess {
                    try await self.contract.suppressions.batch.add.create(Resend.API.Suppressions.Batch.Add.Request.Create(emails: emails))
                }
            }

            public struct Remove: Sendable {
                let contract: Resend.API
                public func create(emails: [String]? = nil, ids: [String]? = nil) async throws(Resend.Failure) -> Resend.BatchRemoveSuppressionsResponseSuccess {
                    try await self.contract.suppressions.batch.remove.create(Resend.API.Suppressions.Batch.Remove.Request.Create(emails: emails, ids: ids))
                }
            }
        }
    }
}
