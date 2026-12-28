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
public import Mailchimp_Types_2

extension MailchimpContracts3.Lists {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GrowthHistory: GrowthHistory.Interface, Sendable {
        public protocol Interface {
            func list(listId: String, _ query: MailchimpContracts3.Lists.GrowthHistory.Request.ListQuery) async throws(Mailchimp.Failure) -> MailchimpContracts3.Lists.GrowthHistory.Reply.List
            func get(listId: String, month: String, _ query: MailchimpContracts3.Lists.GrowthHistory.Request.GetQuery) async throws(Mailchimp.Failure) -> Mailchimp.GrowthHistory
        }
    }
}

extension MailchimpContracts3.Lists.GrowthHistory: HTTP.Interface {}

extension MailchimpContracts3.Lists.GrowthHistory.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/lists"
        \.listId
        "growth-history"
        HTTP.Query.form(MailchimpContracts3.Lists.GrowthHistory.Request.ListQuery.self)
    }
}

extension MailchimpContracts3.Lists.GrowthHistory.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/lists"
        \.listId
        "growth-history"
        \.month
        HTTP.Query.form(MailchimpContracts3.Lists.GrowthHistory.Request.GetQuery.self)
    }
}

extension MailchimpContracts3.Lists.GrowthHistory {
    public enum Request {}
}

extension MailchimpContracts3.Lists.GrowthHistory.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: Mailchimp.Joined<String>?
        public var excludeFields: Mailchimp.Joined<String>?
        public var count: Int64?
        public var offset: Int64?
        public var sortField: String?
        public var sortDir: MailchimpContracts3.Lists.GrowthHistory.Request.ListQuery.SortDir?

        public init(
            fields: Mailchimp.Joined<String>? = nil,
            excludeFields: Mailchimp.Joined<String>? = nil,
            count: Int64? = nil,
            offset: Int64? = nil,
            sortField: String? = nil,
            sortDir: MailchimpContracts3.Lists.GrowthHistory.Request.ListQuery.SortDir? = nil
        ) {
            self.fields = fields
            self.excludeFields = excludeFields
            self.count = count
            self.offset = offset
            self.sortField = sortField
            self.sortDir = sortDir
        }
    }
}

extension MailchimpContracts3.Lists.GrowthHistory.Request {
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

extension MailchimpContracts3.Lists.GrowthHistory {
    public enum Reply {}
}

extension MailchimpContracts3.Lists.GrowthHistory.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts3.Lists.GrowthHistory.Reply.List.Links]?
        public var history: [Mailchimp.GrowthHistory]?
        public var listId: String?
        public var totalItems: Int64?

        public init(links: [MailchimpContracts3.Lists.GrowthHistory.Reply.List.Links]? = nil, history: [Mailchimp.GrowthHistory]? = nil, listId: String? = nil, totalItems: Int64? = nil) {
            self.links = links
            self.history = history
            self.listId = listId
            self.totalItems = totalItems
        }
    }
}

extension MailchimpContracts3.Lists.GrowthHistory.Request.ListQuery.SortDir {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.GrowthHistory.Request.ListQuery {
    public enum SortDir: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case desc = "DESC"
    }
}

extension MailchimpContracts3.Lists.GrowthHistory.Reply.List.Links.Method {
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

extension MailchimpContracts3.Lists.GrowthHistory.Reply.List.Links {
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

extension MailchimpContracts3.Lists.GrowthHistory.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts3.Lists.GrowthHistory.Reply.List.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts3.Lists.GrowthHistory.Reply.List.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}
