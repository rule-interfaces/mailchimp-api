public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Mailchimp_Publications
public import Mailchimp_Types

extension MailchimpContracts3.Lists.Members {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            func list(
                listId: String,
                subscriberHash: String,
                _ query: MailchimpContracts3.Lists.Members.Events.Request.ListQuery
            ) async throws(Mailchimp.Failure) -> MailchimpContracts3.Lists.Members.Events.Reply.List
            func create(listId: String, subscriberHash: String, _ request: MailchimpContracts3.Lists.Members.Events.Request.Create) async throws(Mailchimp.Failure)
        }
    }
}

extension MailchimpContracts3.Lists.Members.Events: HTTP.Interface {}

extension MailchimpContracts3.Lists.Members.Events.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/lists"
        \.listId
        "members"
        \.subscriberHash
        "events"
        HTTP.Query.form(MailchimpContracts3.Lists.Members.Events.Request.ListQuery.self)
    }
}

extension MailchimpContracts3.Lists.Members.Events.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "3.0/lists"
        \.listId
        "members"
        \.subscriberHash
        "events"
        HTTP.Body.json(MailchimpContracts3.Lists.Members.Events.Request.Create.self)
    }
}

extension MailchimpContracts3.Lists.Members.Events {
    public enum Request {}
}

extension MailchimpContracts3.Lists.Members.Events.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var count: Int64?
        public var offset: Int64?
        public var fields: Mailchimp.Joined<String>?
        public var excludeFields: Mailchimp.Joined<String>?

        public init(count: Int64? = nil, offset: Int64? = nil, fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) {
            self.count = count
            self.offset = offset
            self.fields = fields
            self.excludeFields = excludeFields
        }
    }
}

extension MailchimpContracts3.Lists.Members.Events.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var isSyncing: Bool?
        public var occurredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var properties: [String: String]?

        public init(name: String, isSyncing: Bool? = nil, occurredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, properties: [String: String]? = nil) {
            self.name = name
            self.isSyncing = isSyncing
            self.occurredAt = occurredAt
            self.properties = properties
        }
    }
}

extension MailchimpContracts3.Lists.Members.Events {
    public enum Reply {}
}

extension MailchimpContracts3.Lists.Members.Events.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts3.Lists.Members.Events.Reply.List.Links]?
        public var events: [MailchimpContracts3.Lists.Members.Events.Reply.List.Events]?
        public var totalItems: Int64?

        public init(links: [MailchimpContracts3.Lists.Members.Events.Reply.List.Links]? = nil, events: [MailchimpContracts3.Lists.Members.Events.Reply.List.Events]? = nil, totalItems: Int64? = nil) {
            self.links = links
            self.events = events
            self.totalItems = totalItems
        }
    }
}

extension MailchimpContracts3.Lists.Members.Events.Reply.List.Links.Method {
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

extension MailchimpContracts3.Lists.Members.Events.Reply.List.Links {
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

extension MailchimpContracts3.Lists.Members.Events.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts3.Lists.Members.Events.Reply.List.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts3.Lists.Members.Events.Reply.List.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension MailchimpContracts3.Lists.Members.Events.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Events: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var occurredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var properties: [String: String]?

        public init(name: String? = nil, occurredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, properties: [String: String]? = nil) {
            self.name = name
            self.occurredAt = occurredAt
            self.properties = properties
        }
    }
}
