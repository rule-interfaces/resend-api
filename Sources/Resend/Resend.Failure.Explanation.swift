public import JSON
public import JSON_Macros
public import Resend_Types

extension Resend.Failure {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        public var name: String?
        public var message: String?

        public init(name: String? = nil, message: String? = nil) {
            self.name = name
            self.message = message
        }
    }
}

extension Resend.Failure.Explanation {
    public var reason: String? { message ?? name }
}
