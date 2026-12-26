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
public import Resend_Types

extension ResendContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Templates: Templates.Interface, Sendable {
        public protocol Interface {
            func get(_ query: ResendContracts.API.Templates.Request.GetQuery) async throws(Resend.Failure) -> Resend.ListTemplatesResponseSuccess
            func create(_ request: ResendContracts.API.Templates.Request.Create) async throws(Resend.Failure) -> Resend.CreateTemplateResponseSuccess
            func get(id: String) async throws(Resend.Failure) -> Resend.Template
            func update(id: String, _ request: ResendContracts.API.Templates.Request.Update) async throws(Resend.Failure) -> Resend.UpdateTemplateResponseSuccess
            func delete(id: String) async throws(Resend.Failure) -> Resend.RemoveTemplateResponseSuccess
            func publish(id: String) async throws(Resend.Failure) -> Resend.PublishTemplateResponseSuccess
            func duplicate(id: String) async throws(Resend.Failure) -> Resend.DuplicateTemplateResponseSuccess
        }
    }
}

extension ResendContracts.API.Templates: HTTP.Interface {}

extension ResendContracts.API.Templates.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "templates"
        HTTP.Query.form(ResendContracts.API.Templates.Request.GetQuery.self)
    }
}

extension ResendContracts.API.Templates.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "templates"
        HTTP.Body.json(ResendContracts.API.Templates.Request.Create.self)
    }
}

extension ResendContracts.API.Templates.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "templates"
        \.id
    }
}

extension ResendContracts.API.Templates.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "templates"
        \.id
        HTTP.Body.json(ResendContracts.API.Templates.Request.Update.self)
    }
}

extension ResendContracts.API.Templates.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "templates"
        \.id
    }
}

extension ResendContracts.API.Templates.Publish: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "templates"
        \.id
        "publish"
    }
}

extension ResendContracts.API.Templates.Duplicate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "templates"
        \.id
        "duplicate"
    }
}

extension ResendContracts.API.Templates {
    public enum Request {}
}

extension ResendContracts.API.Templates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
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

extension ResendContracts.API.Templates.Request {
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

extension ResendContracts.API.Templates.Request {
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
