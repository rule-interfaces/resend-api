public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContactImportCounts: Hashable, Sendable, JSON.Coded {
        public var total: Int64?
        public var created: Int64?
        public var updated: Int64?
        public var skipped: Int64?
        public var failed: Int64?

        public init(total: Int64? = nil, created: Int64? = nil, updated: Int64? = nil, skipped: Int64? = nil, failed: Int64? = nil) {
            self.total = total
            self.created = created
            self.updated = updated
            self.skipped = skipped
            self.failed = failed
        }
    }
}
