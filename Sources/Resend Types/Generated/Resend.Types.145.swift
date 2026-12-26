public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveInboxDraftResponseSuccess: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let deleted: Resend.RemoveInboxDraftResponseSuccess.Deleted

        public init(object: String, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.object = object
            self.id = id
            self.deleted = .`true`
        }

        private init(object: String, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, deleted: Resend.RemoveInboxDraftResponseSuccess.Deleted) {
            self.object = object
            self.id = id
            self.deleted = deleted
        }
    }
}

extension Resend.RemoveInboxDraftResponseSuccess.Deleted {
    public static var coder: Resend.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension Resend.RemoveInboxDraftResponseSuccess {
    public enum Deleted: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
