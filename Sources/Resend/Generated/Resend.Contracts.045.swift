public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Resend_Types

extension ResendContracts.API.Inboxes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Agent: Agent.Interface, Sendable {
        public protocol Interface {
            func get(inboxId: String) async throws(Resend.Failure) -> Resend.GetInboxAgentResponseSuccess
            func update(inboxId: String, _ request: ResendContracts.API.Inboxes.Agent.Request.Update) async throws(Resend.Failure) -> Resend.UpdateInboxAgentResponseSuccess
        }
    }
}

extension ResendContracts.API.Inboxes.Agent: HTTP.Interface {}

extension ResendContracts.API.Inboxes.Agent.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "inboxes"
        \.inboxId
        "agent"
    }
}

extension ResendContracts.API.Inboxes.Agent.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "inboxes"
        \.inboxId
        "agent"
        HTTP.Body.json(ResendContracts.API.Inboxes.Agent.Request.Update.self)
    }
}

extension ResendContracts.API.Inboxes.Agent {
    public enum Request {}
}

extension ResendContracts.API.Inboxes.Agent.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var instructions: String?
        public var tone: ResendContracts.API.Inboxes.Agent.Request.Update.Tone?
        public var actions: [ResendContracts.API.Inboxes.Agent.Request.Update.Actions]?

        public init(instructions: String? = nil, tone: ResendContracts.API.Inboxes.Agent.Request.Update.Tone? = nil, actions: [ResendContracts.API.Inboxes.Agent.Request.Update.Actions]? = nil) {
            self.instructions = instructions
            self.tone = tone
            self.actions = actions
        }
    }
}

extension ResendContracts.API.Inboxes.Agent.Request.Update.Tone {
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

extension ResendContracts.API.Inboxes.Agent.Request.Update.Actions {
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

extension ResendContracts.API.Inboxes.Agent.Request.Update {
    public enum Tone: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case conciseProfessional
        case conciseCasual
        case expandedProfessional
        case expandedCasual
        case other(String)
    }
}

extension ResendContracts.API.Inboxes.Agent.Request.Update {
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
