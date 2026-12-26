public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DomainConnectLinkResponse: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var supported: Bool
        public var dnsProvider: String?
        public var links: [Resend.DomainConnectLink]?

        public init(object: String, supported: Bool, dnsProvider: String? = nil, links: [Resend.DomainConnectLink]? = nil) {
            self.object = object
            self.supported = supported
            self.dnsProvider = dnsProvider
            self.links = links
        }
    }
}
