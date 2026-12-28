import Coder_Macros
public import JSON
public import JSON_Macros
public import Mailchimp_Publications

extension Mailchimp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListWebhooks: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [Mailchimp.ListWebhooks.Links]?
        public var events: Mailchimp.ListWebhooks.Events?
        public var id: String?
        public var listId: String?
        public var signingEnabled: Bool?
        public var sources: Mailchimp.ListWebhooks.Sources?
        public var url: String?

        public init(
            links: [Mailchimp.ListWebhooks.Links]? = nil,
            events: Mailchimp.ListWebhooks.Events? = nil,
            id: String? = nil,
            listId: String? = nil,
            signingEnabled: Bool? = nil,
            sources: Mailchimp.ListWebhooks.Sources? = nil,
            url: String? = nil
        ) {
            self.links = links
            self.events = events
            self.id = id
            self.listId = listId
            self.signingEnabled = signingEnabled
            self.sources = sources
            self.url = url
        }
    }
}

extension Mailchimp.ListWebhooks.Links.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GET": .get
            case "POST": .post
            case "PUT": .put
            case "PATCH": .patch
            case "DELETE": .delete
            case "OPTIONS": .options
            case "HEAD": .head
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .get: "GET"
        case .post: "POST"
        case .put: "PUT"
        case .patch: "PATCH"
        case .delete: "DELETE"
        case .options: "OPTIONS"
        case .head: "HEAD"
        case .other(let value): value
        }
    }
}

extension Mailchimp.ListWebhooks.Links {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case put
        case patch
        case delete
        case options
        case head
        case other(String)
    }
}

extension Mailchimp.ListWebhooks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: Mailchimp.ListWebhooks.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: Mailchimp.ListWebhooks.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension Mailchimp.ListWebhooks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Events: Hashable, Sendable, JSON.Coded {
        public var campaign: Bool?
        public var cleaned: Bool?
        public var profile: Bool?
        public var subscribe: Bool?
        public var unsubscribe: Bool?
        public var upemail: Bool?
        public var smsSubscribe: Bool?
        public var smsUnsubscribe: Bool?
        public var upsms: Bool?
        public var smsCampaign: Bool?

        public init(
            campaign: Bool? = nil,
            cleaned: Bool? = nil,
            profile: Bool? = nil,
            subscribe: Bool? = nil,
            unsubscribe: Bool? = nil,
            upemail: Bool? = nil,
            smsSubscribe: Bool? = nil,
            smsUnsubscribe: Bool? = nil,
            upsms: Bool? = nil,
            smsCampaign: Bool? = nil
        ) {
            self.campaign = campaign
            self.cleaned = cleaned
            self.profile = profile
            self.subscribe = subscribe
            self.unsubscribe = unsubscribe
            self.upemail = upemail
            self.smsSubscribe = smsSubscribe
            self.smsUnsubscribe = smsUnsubscribe
            self.upsms = upsms
            self.smsCampaign = smsCampaign
        }
    }
}

extension Mailchimp.ListWebhooks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sources: Hashable, Sendable, JSON.Coded {
        public var admin: Bool?
        public var api: Bool?
        public var user: Bool?

        public init(admin: Bool? = nil, api: Bool? = nil, user: Bool? = nil) {
            self.admin = admin
            self.api = api
            self.user = user
        }
    }
}
