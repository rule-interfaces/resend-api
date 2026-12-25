import Coder_Macros
public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddContactToSegmentResponseSuccess: Hashable, Sendable, JSON.Coded {
        public var id: String?
        @Named("audienceId")
        public var audienceId: String?

        public init(id: String? = nil, audienceId: String? = nil) {
            self.id = id
            self.audienceId = audienceId
        }
    }
}
