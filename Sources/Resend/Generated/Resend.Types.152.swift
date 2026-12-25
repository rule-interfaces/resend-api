public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailMetricsDataRow: Hashable, Sendable, JSON.Coded {
        public var period: String?
        public var domainId: String?
        public var domainName: String?
        public var emailId: String?
        public var broadcastId: String?
        public var broadcastName: String?
        @Rest
        public var additional: [String: Double]

        public init(
            period: String? = nil,
            domainId: String? = nil,
            domainName: String? = nil,
            emailId: String? = nil,
            broadcastId: String? = nil,
            broadcastName: String? = nil,
            additional: [String: Double] = [:]
        ) {
            self.period = period
            self.domainId = domainId
            self.domainName = domainName
            self.emailId = emailId
            self.broadcastId = broadcastId
            self.broadcastName = broadcastName
            self.additional = additional
        }
    }
}
