public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListSecurityChecksResponse: Hashable, Sendable, JSON.Coded {
        public let object: Resend.ListSecurityChecksResponse.Object
        public let hasMore: Resend.ListSecurityChecksResponse.HasMore
        public var data: [Resend.SecurityCheck]

        public init(data: [Resend.SecurityCheck]) {
            self.data = data
            self.object = .list
            self.hasMore = .`false`
        }

        private init(object: Resend.ListSecurityChecksResponse.Object, hasMore: Resend.ListSecurityChecksResponse.HasMore, data: [Resend.SecurityCheck]) {
            self.object = object
            self.hasMore = hasMore
            self.data = data
        }
    }
}

extension Resend.ListSecurityChecksResponse.Object {
    public var description: String { rawValue }
}

extension Resend.ListSecurityChecksResponse.HasMore {
    public static var coder: Resend.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(false) else { throw .typeMismatch(expected: "false", got: "another value") }
                return .`false`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(false) }
        )
    }
}

extension Resend.ListSecurityChecksResponse {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension Resend.ListSecurityChecksResponse {
    public enum HasMore: Hashable, Sendable, JSON.Coded {
        case `false`
    }
}
