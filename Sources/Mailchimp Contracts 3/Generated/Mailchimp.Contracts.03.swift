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

extension MailchimpContracts3.Lists {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Clients: Clients.Interface, Sendable {
        public protocol Interface {
            func list(listId: String, _ query: MailchimpContracts3.Lists.Clients.Request.ListQuery) async throws(Mailchimp.Failure) -> MailchimpContracts3.Lists.Clients.Reply.List
        }
    }
}

extension MailchimpContracts3.Lists.Clients: HTTP.Interface {}

extension MailchimpContracts3.Lists.Clients.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/lists"
        \.listId
        "clients"
        HTTP.Query.form(MailchimpContracts3.Lists.Clients.Request.ListQuery.self)
    }
}

extension MailchimpContracts3.Lists.Clients {
    public enum Request {}
}

extension MailchimpContracts3.Lists.Clients.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: Mailchimp.Joined<String>?
        public var excludeFields: Mailchimp.Joined<String>?

        public init(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) {
            self.fields = fields
            self.excludeFields = excludeFields
        }
    }
}

extension MailchimpContracts3.Lists.Clients {
    public enum Reply {}
}

extension MailchimpContracts3.Lists.Clients.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts3.Lists.Clients.Reply.List.Links]?
        public var clients: [MailchimpContracts3.Lists.Clients.Reply.List.Clients]?
        public var listId: String?
        public var totalItems: Int64?

        public init(
            links: [MailchimpContracts3.Lists.Clients.Reply.List.Links]? = nil,
            clients: [MailchimpContracts3.Lists.Clients.Reply.List.Clients]? = nil,
            listId: String? = nil,
            totalItems: Int64? = nil
        ) {
            self.links = links
            self.clients = clients
            self.listId = listId
            self.totalItems = totalItems
        }
    }
}

extension MailchimpContracts3.Lists.Clients.Reply.List.Links.Method {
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

extension MailchimpContracts3.Lists.Clients.Reply.List.Links {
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

extension MailchimpContracts3.Lists.Clients.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts3.Lists.Clients.Reply.List.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts3.Lists.Clients.Reply.List.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension MailchimpContracts3.Lists.Clients.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Clients: Hashable, Sendable, JSON.Coded {
        public var client: String?
        public var members: Int64?

        public init(client: String? = nil, members: Int64? = nil) {
            self.client = client
            self.members = members
        }
    }
}
