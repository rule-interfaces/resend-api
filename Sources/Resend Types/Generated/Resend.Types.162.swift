public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityCheckSdkVersionFinding: Hashable, Sendable, JSON.Coded {
        public let object: Resend.SecurityCheckSdkVersionFinding.Object
        public var id: String
        public var name: String
        public var latestVersion: String?
        public var apiKeyNames: [String]?
        public var callerCount: Int64?

        public init(id: String, name: String, latestVersion: String? = nil, apiKeyNames: [String]? = nil, callerCount: Int64? = nil) {
            self.id = id
            self.name = name
            self.latestVersion = latestVersion
            self.apiKeyNames = apiKeyNames
            self.callerCount = callerCount
            self.object = .sdkVersion
        }

        private init(object: Resend.SecurityCheckSdkVersionFinding.Object, id: String, name: String, latestVersion: String?, apiKeyNames: [String]?, callerCount: Int64?) {
            self.object = object
            self.id = id
            self.name = name
            self.latestVersion = latestVersion
            self.apiKeyNames = apiKeyNames
            self.callerCount = callerCount
        }
    }
}

extension Resend.SecurityCheckSdkVersionFinding.Object {
    public var description: String { rawValue }
}

extension Resend.SecurityCheckSdkVersionFinding {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sdkVersion = "sdk_version"
    }
}
