public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityCheckApiKeyFinding: Hashable, Sendable, JSON.Coded {
        public let object: Resend.SecurityCheckApiKeyFinding.Object
        public var id: String
        public var name: String

        public init(id: String, name: String) {
            self.id = id
            self.name = name
            self.object = .apiKey
        }

        private init(object: Resend.SecurityCheckApiKeyFinding.Object, id: String, name: String) {
            self.object = object
            self.id = id
            self.name = name
        }
    }
}

extension Resend.SecurityCheckApiKeyFinding.Object {
    public var description: String { rawValue }
}

extension Resend.SecurityCheckApiKeyFinding {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case apiKey = "api_key"
    }
}
