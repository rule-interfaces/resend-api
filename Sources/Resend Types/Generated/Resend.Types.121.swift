public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetUsageResponseSuccess: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var emails: Resend.GetUsageResponseSuccess.Emails?
        public var contacts: Resend.GetUsageResponseSuccess.Contacts?
        public var segments: Resend.GetUsageResponseSuccess.Segments?
        public var broadcasts: Resend.GetUsageResponseSuccess.Broadcasts?
        public var aiCredits: Resend.GetUsageResponseSuccess.AiCredits?
        public var automationRuns: Resend.GetUsageResponseSuccess.AutomationRuns?
        public var domains: Resend.GetUsageResponseSuccess.Domains?
        public var rateLimit: Resend.GetUsageResponseSuccess.RateLimit?

        public init(
            object: String? = nil,
            emails: Resend.GetUsageResponseSuccess.Emails? = nil,
            contacts: Resend.GetUsageResponseSuccess.Contacts? = nil,
            segments: Resend.GetUsageResponseSuccess.Segments? = nil,
            broadcasts: Resend.GetUsageResponseSuccess.Broadcasts? = nil,
            aiCredits: Resend.GetUsageResponseSuccess.AiCredits? = nil,
            automationRuns: Resend.GetUsageResponseSuccess.AutomationRuns? = nil,
            domains: Resend.GetUsageResponseSuccess.Domains? = nil,
            rateLimit: Resend.GetUsageResponseSuccess.RateLimit? = nil
        ) {
            self.object = object
            self.emails = emails
            self.contacts = contacts
            self.segments = segments
            self.broadcasts = broadcasts
            self.aiCredits = aiCredits
            self.automationRuns = automationRuns
            self.domains = domains
            self.rateLimit = rateLimit
        }
    }
}

extension Resend.GetUsageResponseSuccess.Emails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Daily: Hashable, Sendable, JSON.Coded {
        public var used: Int64?
        public var limit: Int64?
        public var sent: Int64?
        public var received: Int64?
        public var resetsAt: String?

        public init(used: Int64? = nil, limit: Int64? = nil, sent: Int64? = nil, received: Int64? = nil, resetsAt: String? = nil) {
            self.used = used
            self.limit = limit
            self.sent = sent
            self.received = received
            self.resetsAt = resetsAt
        }
    }
}

extension Resend.GetUsageResponseSuccess.Emails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Monthly: Hashable, Sendable, JSON.Coded {
        public var used: Int64?
        public var limit: Int64?
        public var sent: Int64?
        public var received: Int64?
        public var resetsAt: String?

        public init(used: Int64? = nil, limit: Int64? = nil, sent: Int64? = nil, received: Int64? = nil, resetsAt: String? = nil) {
            self.used = used
            self.limit = limit
            self.sent = sent
            self.received = received
            self.resetsAt = resetsAt
        }
    }
}

extension Resend.GetUsageResponseSuccess {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Emails: Hashable, Sendable, JSON.Coded {
        public var daily: Resend.GetUsageResponseSuccess.Emails.Daily?
        public var monthly: Resend.GetUsageResponseSuccess.Emails.Monthly?

        public init(daily: Resend.GetUsageResponseSuccess.Emails.Daily? = nil, monthly: Resend.GetUsageResponseSuccess.Emails.Monthly? = nil) {
            self.daily = daily
            self.monthly = monthly
        }
    }
}

extension Resend.GetUsageResponseSuccess {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Contacts: Hashable, Sendable, JSON.Coded {
        public var used: Int64?
        public var limit: Int64?

        public init(used: Int64? = nil, limit: Int64? = nil) {
            self.used = used
            self.limit = limit
        }
    }
}

extension Resend.GetUsageResponseSuccess {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Segments: Hashable, Sendable, JSON.Coded {
        public var used: Int64?
        public var limit: Int64?

        public init(used: Int64? = nil, limit: Int64? = nil) {
            self.used = used
            self.limit = limit
        }
    }
}

extension Resend.GetUsageResponseSuccess {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Broadcasts: Hashable, Sendable, JSON.Coded {
        public var used: Int64?
        public var limit: JSON?

        public init(used: Int64? = nil, limit: JSON? = nil) {
            self.used = used
            self.limit = limit
        }
    }
}

extension Resend.GetUsageResponseSuccess {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiCredits: Hashable, Sendable, JSON.Coded {
        public var used: Int64?
        public var limit: Int64?
        public var nextIncreaseAt: String?

        public init(used: Int64? = nil, limit: Int64? = nil, nextIncreaseAt: String? = nil) {
            self.used = used
            self.limit = limit
            self.nextIncreaseAt = nextIncreaseAt
        }
    }
}

extension Resend.GetUsageResponseSuccess {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationRuns: Hashable, Sendable, JSON.Coded {
        public var used: Int64?
        public var limit: Int64?
        public var resetsAt: String?

        public init(used: Int64? = nil, limit: Int64? = nil, resetsAt: String? = nil) {
            self.used = used
            self.limit = limit
            self.resetsAt = resetsAt
        }
    }
}

extension Resend.GetUsageResponseSuccess {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Domains: Hashable, Sendable, JSON.Coded {
        public var used: Int64?
        public var limit: Int64?

        public init(used: Int64? = nil, limit: Int64? = nil) {
            self.used = used
            self.limit = limit
        }
    }
}

extension Resend.GetUsageResponseSuccess {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RateLimit: Hashable, Sendable, JSON.Coded {
        public var limit: Int64?
        public var duration: String?

        public init(limit: Int64? = nil, duration: String? = nil) {
            self.limit = limit
            self.duration = duration
        }
    }
}
