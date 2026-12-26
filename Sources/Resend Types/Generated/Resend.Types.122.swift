public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetInboxAgentResponseSuccess: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var actions: [Resend.GetInboxAgentResponseSuccess.Actions]
        public var instructions: String?
        public var tone: Resend.GetInboxAgentResponseSuccess.Tone?

        public init(object: String, actions: [Resend.GetInboxAgentResponseSuccess.Actions], instructions: String? = nil, tone: Resend.GetInboxAgentResponseSuccess.Tone? = nil) {
            self.object = object
            self.actions = actions
            self.instructions = instructions
            self.tone = tone
        }
    }
}

extension Resend.GetInboxAgentResponseSuccess.Tone {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "concise_professional": .conciseProfessional
            case "concise_casual": .conciseCasual
            case "expanded_professional": .expandedProfessional
            case "expanded_casual": .expandedCasual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .conciseProfessional: "concise_professional"
        case .conciseCasual: "concise_casual"
        case .expandedProfessional: "expanded_professional"
        case .expandedCasual: "expanded_casual"
        case .other(let value): value
        }
    }
}

extension Resend.GetInboxAgentResponseSuccess.Actions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "draft_reply": .draftReply
            case "forward_thread": .forwardThread
            case "add_labels": .addLabels
            case "assign_thread": .assignThread
            case "mark_as_spam": .markAsSpam
            case "archive": .archive
            case "move_to_trash": .moveToTrash
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draftReply: "draft_reply"
        case .forwardThread: "forward_thread"
        case .addLabels: "add_labels"
        case .assignThread: "assign_thread"
        case .markAsSpam: "mark_as_spam"
        case .archive: "archive"
        case .moveToTrash: "move_to_trash"
        case .other(let value): value
        }
    }
}

extension Resend.GetInboxAgentResponseSuccess {
    public enum Tone: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case conciseProfessional
        case conciseCasual
        case expandedProfessional
        case expandedCasual
        case other(String)
    }
}

extension Resend.GetInboxAgentResponseSuccess {
    public enum Actions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draftReply
        case forwardThread
        case addLabels
        case assignThread
        case markAsSpam
        case archive
        case moveToTrash
        case other(String)
    }
}
