public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecheckSecurityChecksResponse: Hashable, Sendable, JSON.Coded {
        public let object: Resend.RecheckSecurityChecksResponse.Object

        public init() {
            self.object = .securityCheckRecheck
        }

        private init(object: Resend.RecheckSecurityChecksResponse.Object) {
            self.object = object
        }
    }
}

extension Resend.RecheckSecurityChecksResponse.Object {
    public var description: String { rawValue }
}

extension Resend.RecheckSecurityChecksResponse {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case securityCheckRecheck = "security_check_recheck"
    }
}
