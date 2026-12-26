public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Log: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var createdAt: String?
        public var endpoint: String?
        public var method: Resend.Log.Method?
        public var responseStatus: Int64?
        public var userAgent: String?
        public var requestBody: JSON?
        public var responseBody: JSON?

        public init(
            object: String? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            createdAt: String? = nil,
            endpoint: String? = nil,
            method: Resend.Log.Method? = nil,
            responseStatus: Int64? = nil,
            userAgent: String? = nil,
            requestBody: JSON? = nil,
            responseBody: JSON? = nil
        ) {
            self.object = object
            self.id = id
            self.createdAt = createdAt
            self.endpoint = endpoint
            self.method = method
            self.responseStatus = responseStatus
            self.userAgent = userAgent
            self.requestBody = requestBody
            self.responseBody = responseBody
        }
    }
}

extension Resend.Log.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GET": .get
            case "POST": .post
            case "PUT": .put
            case "DELETE": .delete
            case "PATCH": .patch
            case "OPTIONS": .options
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .get: "GET"
        case .post: "POST"
        case .put: "PUT"
        case .delete: "DELETE"
        case .patch: "PATCH"
        case .options: "OPTIONS"
        case .other(let value): value
        }
    }
}

extension Resend.Log {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case put
        case delete
        case patch
        case options
        case other(String)
    }
}
