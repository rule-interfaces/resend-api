public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailMetricsDataRow: Hashable, Sendable, JSON.Coded {
        public var period: String?
        public var domainId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var domainName: String?
        public var emailId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var broadcastId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var broadcastName: String?
        @Rest
        public var additional: [String: Double]

        public init(
            period: String? = nil,
            domainId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            domainName: String? = nil,
            emailId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            broadcastId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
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
