public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Resend_Types

extension ResendContracts.API.Contacts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Segments: Segments.Interface, Sendable {
        public protocol Interface {
            func get(contactId: String, _ query: ResendContracts.API.Contacts.Segments.Request.GetQuery) async throws(Resend.Failure) -> Resend.ListContactSegmentsResponseSuccess
            func update(contactId: String, segmentId: String) async throws(Resend.Failure) -> Resend.AddContactToSegmentResponseSuccess
            func delete(contactId: String, segmentId: String) async throws(Resend.Failure) -> Resend.RemoveContactFromSegmentResponseSuccess
        }
    }
}

extension ResendContracts.API.Contacts.Segments: HTTP.Interface {}

extension ResendContracts.API.Contacts.Segments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("contacts/imports/{}")
        "contacts"
        \.contactId
        "segments"
        HTTP.Query.form(ResendContracts.API.Contacts.Segments.Request.GetQuery.self)
    }
}

extension ResendContracts.API.Contacts.Segments.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "contacts"
        \.contactId
        "segments"
        \.segmentId
    }
}

extension ResendContracts.API.Contacts.Segments.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "contacts"
        \.contactId
        "segments"
        \.segmentId
    }
}

extension ResendContracts.API.Contacts.Segments {
    public enum Request {}
}

extension ResendContracts.API.Contacts.Segments.Request {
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
