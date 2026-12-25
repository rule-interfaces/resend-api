public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Resend.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Templates: Templates.Interface, Sendable {
        public protocol Interface {
            func get(_ query: Resend.API.Templates.Request.GetQueryQuery) async throws(Resend.Failure) -> Resend.ListTemplatesResponseSuccess
            func create(_ request: Resend.API.Templates.Request.Create) async throws(Resend.Failure) -> Resend.CreateTemplateResponseSuccess
            func get(id: String) async throws(Resend.Failure) -> Resend.Template
            func update(id: String, _ request: Resend.API.Templates.Request.Update) async throws(Resend.Failure) -> Resend.UpdateTemplateResponseSuccess
            func delete(id: String) async throws(Resend.Failure) -> Resend.RemoveTemplateResponseSuccess
            func publish(id: String) async throws(Resend.Failure) -> Resend.PublishTemplateResponseSuccess
            func duplicate(id: String) async throws(Resend.Failure) -> Resend.DuplicateTemplateResponseSuccess
        }
    }
}

extension Resend.API.Templates: HTTP.Interface {}

extension Resend.API.Templates.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "templates"
        HTTP.Query.form(Resend.API.Templates.Request.GetQueryQuery.self)
    }
}

extension Resend.API.Templates.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "templates"
        HTTP.Body.json(Resend.API.Templates.Request.Create.self)
    }
}

extension Resend.API.Templates.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "templates"
        \.id
    }
}

extension Resend.API.Templates.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "templates"
        \.id
        HTTP.Body.json(Resend.API.Templates.Request.Update.self)
    }
}

extension Resend.API.Templates.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "templates"
        \.id
    }
}

extension Resend.API.Templates.Publish: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "templates"
        \.id
        "publish"
    }
}

extension Resend.API.Templates.Duplicate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "templates"
        \.id
        "duplicate"
    }
}

extension Resend.API.Templates {
    public enum Request {}
}

extension Resend.API.Templates.Request {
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

extension Resend.API.Templates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var html: String
        public var alias: String?
        public var from: String?
        public var subject: String?
        public var replyTo: [String]?
        public var text: String?
        public var variables: [Resend.TemplateVariableInput]?

        public init(
            name: String,
            html: String,
            alias: String? = nil,
            from: String? = nil,
            subject: String? = nil,
            replyTo: [String]? = nil,
            text: String? = nil,
            variables: [Resend.TemplateVariableInput]? = nil
        ) {
            self.name = name
            self.html = html
            self.alias = alias
            self.from = from
            self.subject = subject
            self.replyTo = replyTo
            self.text = text
            self.variables = variables
        }
    }
}

extension Resend.API.Templates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var alias: String?
        public var from: String?
        public var subject: String?
        public var replyTo: [String]?
        public var html: String?
        public var text: String?
        public var variables: [Resend.TemplateVariableInput]?

        public init(
            name: String? = nil,
            alias: String? = nil,
            from: String? = nil,
            subject: String? = nil,
            replyTo: [String]? = nil,
            html: String? = nil,
            text: String? = nil,
            variables: [Resend.TemplateVariableInput]? = nil
        ) {
            self.name = name
            self.alias = alias
            self.from = from
            self.subject = subject
            self.replyTo = replyTo
            self.html = html
            self.text = text
            self.variables = variables
        }
    }
}
