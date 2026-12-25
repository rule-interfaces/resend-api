public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Resend.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Logs: Logs.Interface, Sendable {
        public protocol Interface {
            func get(_ query: Resend.API.Logs.Request.GetQueryQuery) async throws(Resend.Failure) -> Resend.ListLogsResponse
            func get(logId: String) async throws(Resend.Failure) -> Resend.Log
        }
    }
}

extension Resend.API.Logs: HTTP.Interface {}

extension Resend.API.Logs.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "logs"
        HTTP.Query.form(Resend.API.Logs.Request.GetQueryQuery.self)
    }
}

extension Resend.API.Logs.GetLogId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "logs"
        \.logId
    }
}

extension Resend.API.Logs {
    public enum Request {}
}

extension Resend.API.Logs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQueryQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var after: String?
        public var before: String?

        public init(limit: Int64? = nil, after: String? = nil, before: String? = nil) {
            self.limit = limit
            self.after = after
            self.before = before
        }
    }
}
