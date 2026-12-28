import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_2

extension MailchimpContracts3.Lists {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Webhooks: Webhooks.Interface, Sendable {
        public protocol Interface {
            func list(listId: String) async throws(Mailchimp.Failure) -> MailchimpContracts3.Lists.Webhooks.Reply.List
            func create(listId: String, _ request: MailchimpContracts3.Lists.Webhooks.Request.Create) async throws(Mailchimp.Failure) -> MailchimpContracts3.Lists.Webhooks.Reply.Create
            func get(listId: String, webhookId: String) async throws(Mailchimp.Failure) -> Mailchimp.ListWebhooks
            func update(listId: String, webhookId: String, _ request: MailchimpContracts3.Lists.Webhooks.Request.Update) async throws(Mailchimp.Failure) -> Mailchimp.ListWebhooks
            func delete(listId: String, webhookId: String) async throws(Mailchimp.Failure)
        }
    }
}

extension MailchimpContracts3.Lists.Webhooks: HTTP.Interface {}

extension MailchimpContracts3.Lists.Webhooks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/lists"
        \.listId
        "webhooks"
    }
}

extension MailchimpContracts3.Lists.Webhooks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "3.0/lists"
        \.listId
        "webhooks"
        HTTP.Body.json(MailchimpContracts3.Lists.Webhooks.Request.Create.self)
    }
}

extension MailchimpContracts3.Lists.Webhooks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/lists"
        \.listId
        "webhooks"
        \.webhookId
    }
}

extension MailchimpContracts3.Lists.Webhooks.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "3.0/lists"
        \.listId
        "webhooks"
        \.webhookId
        HTTP.Body.json(MailchimpContracts3.Lists.Webhooks.Request.Update.self)
    }
}

extension MailchimpContracts3.Lists.Webhooks.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "3.0/lists"
        \.listId
        "webhooks"
        \.webhookId
    }
}

extension MailchimpContracts3.Lists.Webhooks {
    public enum Request {}
}

extension MailchimpContracts3.Lists.Webhooks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var events: MailchimpContracts3.Lists.Webhooks.Request.Create.Events?
        public var sources: MailchimpContracts3.Lists.Webhooks.Request.Create.Sources?
        public var url: String?

        public init(events: MailchimpContracts3.Lists.Webhooks.Request.Create.Events? = nil, sources: MailchimpContracts3.Lists.Webhooks.Request.Create.Sources? = nil, url: String? = nil) {
            self.events = events
            self.sources = sources
            self.url = url
        }
    }
}

extension MailchimpContracts3.Lists.Webhooks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var events: MailchimpContracts3.Lists.Webhooks.Request.Update.Events?
        public var sources: MailchimpContracts3.Lists.Webhooks.Request.Update.Sources?
        public var url: String?

        public init(events: MailchimpContracts3.Lists.Webhooks.Request.Update.Events? = nil, sources: MailchimpContracts3.Lists.Webhooks.Request.Update.Sources? = nil, url: String? = nil) {
            self.events = events
            self.sources = sources
            self.url = url
        }
    }
}

extension MailchimpContracts3.Lists.Webhooks {
    public enum Reply {}
}

extension MailchimpContracts3.Lists.Webhooks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts3.Lists.Webhooks.Reply.List.Links]?
        public var listId: String?
        public var totalItems: Int64?
        public var webhooks: [Mailchimp.ListWebhooks]?

        public init(links: [MailchimpContracts3.Lists.Webhooks.Reply.List.Links]? = nil, listId: String? = nil, totalItems: Int64? = nil, webhooks: [Mailchimp.ListWebhooks]? = nil) {
            self.links = links
            self.listId = listId
            self.totalItems = totalItems
            self.webhooks = webhooks
        }
    }
}

extension MailchimpContracts3.Lists.Webhooks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts3.Lists.Webhooks.Reply.Create.Links]?
        public var events: MailchimpContracts3.Lists.Webhooks.Reply.Create.Events?
        public var id: String?
        public var listId: String?
        public var signingEnabled: Bool?
        public var sources: MailchimpContracts3.Lists.Webhooks.Reply.Create.Sources?
        public var url: String?
        public var signingSecret: String?

        public init(
            links: [MailchimpContracts3.Lists.Webhooks.Reply.Create.Links]? = nil,
            events: MailchimpContracts3.Lists.Webhooks.Reply.Create.Events? = nil,
            id: String? = nil,
            listId: String? = nil,
            signingEnabled: Bool? = nil,
            sources: MailchimpContracts3.Lists.Webhooks.Reply.Create.Sources? = nil,
            url: String? = nil,
            signingSecret: String? = nil
        ) {
            self.links = links
            self.events = events
            self.id = id
            self.listId = listId
            self.signingEnabled = signingEnabled
            self.sources = sources
            self.url = url
            self.signingSecret = signingSecret
        }
    }
}

extension MailchimpContracts3.Lists.Webhooks.Reply.List.Links.Method {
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

extension MailchimpContracts3.Lists.Webhooks.Reply.List.Links {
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

extension MailchimpContracts3.Lists.Webhooks.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts3.Lists.Webhooks.Reply.List.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts3.Lists.Webhooks.Reply.List.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension MailchimpContracts3.Lists.Webhooks.Request.Create {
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

extension MailchimpContracts3.Lists.Webhooks.Request.Create {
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

extension MailchimpContracts3.Lists.Webhooks.Reply.Create.Links.Method {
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

extension MailchimpContracts3.Lists.Webhooks.Reply.Create.Links {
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

extension MailchimpContracts3.Lists.Webhooks.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts3.Lists.Webhooks.Reply.Create.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts3.Lists.Webhooks.Reply.Create.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension MailchimpContracts3.Lists.Webhooks.Reply.Create {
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

extension MailchimpContracts3.Lists.Webhooks.Reply.Create {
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

extension MailchimpContracts3.Lists.Webhooks.Request.Update {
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

extension MailchimpContracts3.Lists.Webhooks.Request.Update {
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
