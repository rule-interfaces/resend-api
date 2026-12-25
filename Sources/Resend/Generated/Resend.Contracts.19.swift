public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface
import JSON

extension Resend.API.Contacts {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Imports: Imports.Interface, Sendable {
        public protocol Interface {
            func get(_ query: Resend.API.Contacts.Imports.Request.GetQueryQuery) async throws(Resend.Failure) -> Resend.ListContactImportsResponseSuccess
            func create(_ request: Resend.API.Contacts.Imports.Request.Create) async throws(Resend.Failure) -> Resend.CreateContactImportResponseSuccess
            func get(id: String) async throws(Resend.Failure) -> Resend.GetContactImportResponseSuccess
        }
    }
}

extension Resend.API.Contacts.Imports: HTTP.Interface {}

extension Resend.API.Contacts.Imports.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "contacts/imports"
        HTTP.Query.form(Resend.API.Contacts.Imports.Request.GetQueryQuery.self)
    }
}

extension Resend.API.Contacts.Imports.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "contacts/imports"
        HTTP.Body.multipart(Resend.API.Contacts.Imports.Request.Create.self)
    }
}

extension Resend.API.Contacts.Imports.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "contacts/imports"
        \.id
    }
}

extension Resend.API.Contacts.Imports {
    public enum Request {}
}

extension Resend.API.Contacts.Imports.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQueryQuery: Hashable, Sendable, Form.Coded {
        public var status: Resend.API.Contacts.Imports.Request.GetQueryQuery.Status?
        public var limit: Int64?
        public var after: String?
        public var before: String?

        public init(status: Resend.API.Contacts.Imports.Request.GetQueryQuery.Status? = nil, limit: Int64? = nil, after: String? = nil, before: String? = nil) {
            self.status = status
            self.limit = limit
            self.after = after
            self.before = before
        }
    }
}

extension Resend.API.Contacts.Imports.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: HTTP.Body.Multipart.File
        public var columnMap: String?
        public var onConflict: Resend.API.Contacts.Imports.Request.Create.Values.OnConflict?
        public var segments: String?
        public var topics: String?

        public init(
            file: HTTP.Body.Multipart.File,
            columnMap: String? = nil,
            onConflict: Resend.API.Contacts.Imports.Request.Create.Values.OnConflict? = nil,
            segments: String? = nil,
            topics: String? = nil
        ) {
            self.file = file
            self.columnMap = columnMap
            self.onConflict = onConflict
            self.segments = segments
            self.topics = topics
        }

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

        @Form(keys: .snake, arrays: .repeated)
        public struct Values: Hashable, Sendable, Form.Coded {
            public var columnMap: String?
            public var onConflict: Resend.API.Contacts.Imports.Request.Create.Values.OnConflict?
            public var segments: String?
            public var topics: String?

            public init(columnMap: String? = nil, onConflict: Resend.API.Contacts.Imports.Request.Create.Values.OnConflict? = nil, segments: String? = nil, topics: String? = nil) {
                self.columnMap = columnMap
                self.onConflict = onConflict
                self.segments = segments
                self.topics = topics
            }
        }
    }
}

extension Resend.API.Contacts.Imports.Request.GetQueryQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded {
        case queued
        case inProgress = "in_progress"
        case completed
        case failed
    }
}

extension Resend.API.Contacts.Imports.Request.Create.Values {
    public enum OnConflict: String, Hashable, Sendable, Form.Coded {
        case upsert
        case skip
    }
}
