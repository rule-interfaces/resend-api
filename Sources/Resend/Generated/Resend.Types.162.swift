public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityCheckSdkVersionFinding: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var id: String
        public var name: String
        public var latestVersion: String?
        public var apiKeyNames: [String]?
        public var callerCount: Int64?

        public init(object: String, id: String, name: String, latestVersion: String? = nil, apiKeyNames: [String]? = nil, callerCount: Int64? = nil) {
            self.object = object
            self.id = id
            self.name = name
            self.latestVersion = latestVersion
            self.apiKeyNames = apiKeyNames
            self.callerCount = callerCount
        }
    }
}
