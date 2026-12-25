public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateBatchEmailsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Resend.CreateBatchEmailsResponse.Data]?

        public init(data: [Resend.CreateBatchEmailsResponse.Data]? = nil) {
            self.data = data
        }
    }
}

extension Resend.CreateBatchEmailsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}
