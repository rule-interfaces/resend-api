public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecheckSecurityChecksResponse: Hashable, Sendable, JSON.Coded {
        public var object: String

        public init(object: String) {
            self.object = object
        }
    }
}
