import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_1

extension MailchimpContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ConnectedSites: ConnectedSites.Interface, Sendable {
        public protocol Interface {
            var actions: MailchimpContracts1.ConnectedSites.Actions { get }
            func list(_ query: MailchimpContracts1.ConnectedSites.Request.ListQuery) async throws(Mailchimp.Failure) -> MailchimpContracts1.ConnectedSites.Reply.List
            func create(_ request: MailchimpContracts1.ConnectedSites.Request.Create) async throws(Mailchimp.Failure) -> Mailchimp.ConnectedSite
            func get(connectedSiteId: String, _ query: MailchimpContracts1.ConnectedSites.Request.GetQuery) async throws(Mailchimp.Failure) -> Mailchimp.ConnectedSite
            func update(connectedSiteId: String, _ request: MailchimpContracts1.ConnectedSites.Request.Update) async throws(Mailchimp.Failure) -> Mailchimp.ConnectedSite
            func delete(connectedSiteId: String) async throws(Mailchimp.Failure)
        }
    }
}

extension MailchimpContracts1.ConnectedSites: HTTP.Interface {}

extension MailchimpContracts1.ConnectedSites.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/connected-sites"
        HTTP.Query.form(MailchimpContracts1.ConnectedSites.Request.ListQuery.self)
    }
}

extension MailchimpContracts1.ConnectedSites.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "3.0/connected-sites"
        HTTP.Body.json(MailchimpContracts1.ConnectedSites.Request.Create.self)
    }
}

extension MailchimpContracts1.ConnectedSites.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/connected-sites"
        \.connectedSiteId
        HTTP.Query.form(MailchimpContracts1.ConnectedSites.Request.GetQuery.self)
    }
}

extension MailchimpContracts1.ConnectedSites.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "3.0/connected-sites"
        \.connectedSiteId
        HTTP.Body.json(MailchimpContracts1.ConnectedSites.Request.Update.self)
    }
}

extension MailchimpContracts1.ConnectedSites.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "3.0/connected-sites"
        \.connectedSiteId
    }
}

extension MailchimpContracts1.ConnectedSites {
    public enum Request {}
}

extension MailchimpContracts1.ConnectedSites.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: Mailchimp.Joined<String>?
        public var excludeFields: Mailchimp.Joined<String>?
        public var count: Int64?
        public var offset: Int64?

        public init(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil, count: Int64? = nil, offset: Int64? = nil) {
            self.fields = fields
            self.excludeFields = excludeFields
            self.count = count
            self.offset = offset
        }
    }
}

extension MailchimpContracts1.ConnectedSites.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var foreignId: String
        public var listId: String?

        public init(domain: String, foreignId: String, listId: String? = nil) {
            self.domain = domain
            self.foreignId = foreignId
            self.listId = listId
        }
    }
}

extension MailchimpContracts1.ConnectedSites.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: Mailchimp.Joined<String>?
        public var excludeFields: Mailchimp.Joined<String>?

        public init(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) {
            self.fields = fields
            self.excludeFields = excludeFields
        }
    }
}

extension MailchimpContracts1.ConnectedSites.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var listId: String

        public init(listId: String) {
            self.listId = listId
        }
    }
}

extension MailchimpContracts1.ConnectedSites {
    public enum Reply {}
}

extension MailchimpContracts1.ConnectedSites.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts1.ConnectedSites.Reply.List.Links]?
        public var sites: [Mailchimp.ConnectedSite]?
        public var totalItems: Int64?

        public init(links: [MailchimpContracts1.ConnectedSites.Reply.List.Links]? = nil, sites: [Mailchimp.ConnectedSite]? = nil, totalItems: Int64? = nil) {
            self.links = links
            self.sites = sites
            self.totalItems = totalItems
        }
    }
}

extension MailchimpContracts1.ConnectedSites.Reply.List.Links.Method {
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

extension MailchimpContracts1.ConnectedSites.Reply.List.Links {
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

extension MailchimpContracts1.ConnectedSites.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts1.ConnectedSites.Reply.List.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts1.ConnectedSites.Reply.List.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}
