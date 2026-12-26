import Coder_Macros
public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveContactFromSegmentResponseSuccess: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var id: String?
        @Named("audienceId")
        public var audienceId: String?
        public var deleted: Bool?

        public init(object: String? = nil, id: String? = nil, audienceId: String? = nil, deleted: Bool? = nil) {
            self.object = object
            self.id = id
            self.audienceId = audienceId
            self.deleted = deleted
        }
    }
}
