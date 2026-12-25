public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetContactResponseSuccess: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var id: String?
        public var email: String?
        public var firstName: String?
        public var lastName: String?
        public var createdAt: String?
        public var unsubscribed: Bool?
        public var properties: JSON?

        public init(
            object: String? = nil,
            id: String? = nil,
            email: String? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            createdAt: String? = nil,
            unsubscribed: Bool? = nil,
            properties: JSON? = nil
        ) {
            self.object = object
            self.id = id
            self.email = email
            self.firstName = firstName
            self.lastName = lastName
            self.createdAt = createdAt
            self.unsubscribed = unsubscribed
            self.properties = properties
        }
    }
}
