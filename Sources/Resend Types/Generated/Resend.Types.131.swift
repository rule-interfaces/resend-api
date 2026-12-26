public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveInboxThreadLabelResponseSuccess: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [Resend.InboxThreadLabel]

        public init(object: String, data: [Resend.InboxThreadLabel]) {
            self.object = object
            self.data = data
        }
    }
}
