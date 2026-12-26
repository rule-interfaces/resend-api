public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_9562
public import Resend_Types

extension ResendContracts.API.Contacts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Imports: Imports.Interface, Sendable {
        public protocol Interface {
            func get(_ query: ResendContracts.API.Contacts.Imports.Request.GetQuery) async throws(Resend.Failure) -> Resend.ListContactImportsResponseSuccess
            func create(_ request: ResendContracts.API.Contacts.Imports.Request.Create) async throws(Resend.Failure) -> Resend.CreateContactImportResponseSuccess
            func get(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Resend.Failure) -> Resend.GetContactImportResponseSuccess
        }
    }
}

extension ResendContracts.API.Contacts.Imports: HTTP.Interface {}

extension ResendContracts.API.Contacts.Imports.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "contacts/imports"
        HTTP.Query.form(ResendContracts.API.Contacts.Imports.Request.GetQuery.self)
    }
}

extension ResendContracts.API.Contacts.Imports.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "contacts/imports"
        HTTP.Body.multipart(ResendContracts.API.Contacts.Imports.Request.Create.self)
    }
}

extension ResendContracts.API.Contacts.Imports.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "contacts/imports"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension ResendContracts.API.Contacts.Imports {
    public enum Request {}
}

extension ResendContracts.API.Contacts.Imports.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var status: ResendContracts.API.Contacts.Imports.Request.GetQuery.Status?
        public var limit: Int64?
        public var after: String?
        public var before: String?

        public init(status: ResendContracts.API.Contacts.Imports.Request.GetQuery.Status? = nil, limit: Int64? = nil, after: String? = nil, before: String? = nil) {
            self.status = status
            self.limit = limit
            self.after = after
            self.before = before
        }
    }
}

extension ResendContracts.API.Contacts.Imports.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: HTTP.Body.Multipart.File
        public var columnMap: String?
        public var onConflict: ResendContracts.API.Contacts.Imports.Request.Create.Values.OnConflict?
        public var segments: String?
        public var topics: String?

        public init(
            file: HTTP.Body.Multipart.File,
            columnMap: String? = nil,
            onConflict: ResendContracts.API.Contacts.Imports.Request.Create.Values.OnConflict? = nil,
            segments: String? = nil,
            topics: String? = nil
        ) {
            self.file = file
            self.columnMap = columnMap
            self.onConflict = onConflict
            self.segments = segments
            self.topics = topics
        }
    }
}

extension ResendContracts.API.Contacts.Imports.Request.GetQuery.Status {
    public var description: String { rawValue }
}

extension ResendContracts.API.Contacts.Imports.Request.GetQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case queued
        case inProgress = "in_progress"
        case completed
        case failed
    }
}

extension ResendContracts.API.Contacts.Imports.Request.Create.Values.OnConflict {
    public var description: String { rawValue }
}

extension ResendContracts.API.Contacts.Imports.Request.Create.Values {
    public enum OnConflict: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case upsert
        case skip
    }
}

extension ResendContracts.API.Contacts.Imports.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let file = files["file"]?.first else { return nil }
        self.init(file: file, columnMap: values.columnMap, onConflict: values.onConflict, segments: values.segments, topics: values.topics)
    }

    public var values: Values { .init(columnMap: columnMap, onConflict: onConflict, segments: segments, topics: topics) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["file"] = [file]
        return parts
    }
}

extension ResendContracts.API.Contacts.Imports.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var columnMap: String?
        public var onConflict: ResendContracts.API.Contacts.Imports.Request.Create.Values.OnConflict?
        public var segments: String?
        public var topics: String?

        public init(columnMap: String? = nil, onConflict: ResendContracts.API.Contacts.Imports.Request.Create.Values.OnConflict? = nil, segments: String? = nil, topics: String? = nil) {
            self.columnMap = columnMap
            self.onConflict = onConflict
            self.segments = segments
            self.topics = topics
        }
    }
}
