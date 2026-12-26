public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListInboxLabelsResponseSuccess: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [Resend.InboxLabel]

        public init(object: String, data: [Resend.InboxLabel]) {
            self.object = object
            self.data = data
        }
    }
}
