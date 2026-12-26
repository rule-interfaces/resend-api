public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Resend_Types

extension ResendContracts.API.Broadcasts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Recipients: Recipients.Interface, Sendable {
        public protocol Interface {
            func get(id: String, _ query: ResendContracts.API.Broadcasts.Recipients.Request.GetQuery) async throws(Resend.Failure) -> Resend.ListBroadcastRecipientsResponseSuccess
        }
    }
}

extension ResendContracts.API.Broadcasts.Recipients: HTTP.Interface {}

extension ResendContracts.API.Broadcasts.Recipients.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "broadcasts"
        \.id
        "recipients"
        HTTP.Query.form(ResendContracts.API.Broadcasts.Recipients.Request.GetQuery.self)
    }
}

extension ResendContracts.API.Broadcasts.Recipients {
    public enum Request {}
}

extension ResendContracts.API.Broadcasts.Recipients.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var type: ResendContracts.API.Broadcasts.Recipients.Request.GetQuery.TypeValue
        public var email: String?
        public var bounceType: ResendContracts.API.Broadcasts.Recipients.Request.GetQuery.BounceType?
        public var limit: Int64?
        public var after: String?
        public var before: String?

        public init(
            type: ResendContracts.API.Broadcasts.Recipients.Request.GetQuery.TypeValue,
            email: String? = nil,
            bounceType: ResendContracts.API.Broadcasts.Recipients.Request.GetQuery.BounceType? = nil,
            limit: Int64? = nil,
            after: String? = nil,
            before: String? = nil
        ) {
            self.type = type
            self.email = email
            self.bounceType = bounceType
            self.limit = limit
            self.after = after
            self.before = before
        }
    }
}

extension ResendContracts.API.Broadcasts.Recipients.Request.GetQuery.TypeValue {
    public var description: String { rawValue }
}

extension ResendContracts.API.Broadcasts.Recipients.Request.GetQuery.BounceType {
    public var description: String { rawValue }
}

extension ResendContracts.API.Broadcasts.Recipients.Request.GetQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case sent
        case delivered
        case opened
        case clicked
        case bounced
        case complained
        case unsubscribed
        case suppressed
    }
}

extension ResendContracts.API.Broadcasts.Recipients.Request.GetQuery {
    public enum BounceType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case permanent
        case transient
        case undetermined
    }
}
