public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetInboxResponseSuccess: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var emailAddress: String
        public var domainId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var unread: Int64
        public var drafts: Int64
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var receivingAddress: String?
        public var fromName: String?
        public var lastReceived: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            object: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            emailAddress: String,
            domainId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            unread: Int64,
            drafts: Int64,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            receivingAddress: String? = nil,
            fromName: String? = nil,
            lastReceived: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.object = object
            self.id = id
            self.name = name
            self.emailAddress = emailAddress
            self.domainId = domainId
            self.unread = unread
            self.drafts = drafts
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.receivingAddress = receivingAddress
            self.fromName = fromName
            self.lastReceived = lastReceived
        }
    }
}
