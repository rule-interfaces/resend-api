public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchAddSuppressionsResponseSuccess: Hashable, Sendable, JSON.Coded {
        public var data: [Resend.BatchAddSuppressionsResponseSuccess.Data]?

        public init(data: [Resend.BatchAddSuppressionsResponseSuccess.Data]? = nil) {
            self.data = data
        }
    }
}

extension Resend.BatchAddSuppressionsResponseSuccess {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var id: String?

        public init(object: String? = nil, id: String? = nil) {
            self.object = object
            self.id = id
        }
    }
}
