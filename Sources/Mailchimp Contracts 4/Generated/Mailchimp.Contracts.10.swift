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

extension MailchimpContracts4.Reports {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OpenDetails: OpenDetails.Interface, Sendable {
        public protocol Interface {
            func list(campaignId: String, _ query: MailchimpContracts4.Reports.OpenDetails.Request.ListQuery) async throws(Mailchimp.Failure) -> MailchimpContracts4.Reports.OpenDetails.Reply.List
            func get(campaignId: String, subscriberHash: String, _ query: MailchimpContracts4.Reports.OpenDetails.Request.GetQuery) async throws(Mailchimp.Failure) -> Mailchimp.OpenActivity
        }
    }
}

extension MailchimpContracts4.Reports.OpenDetails: HTTP.Interface {}

extension MailchimpContracts4.Reports.OpenDetails.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/reports"
        \.campaignId
        "open-details"
        HTTP.Query.form(MailchimpContracts4.Reports.OpenDetails.Request.ListQuery.self)
    }
}

extension MailchimpContracts4.Reports.OpenDetails.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/reports"
        \.campaignId
        "open-details"
        \.subscriberHash
        HTTP.Query.form(MailchimpContracts4.Reports.OpenDetails.Request.GetQuery.self)
    }
}

extension MailchimpContracts4.Reports.OpenDetails {
    public enum Request {}
}

extension MailchimpContracts4.Reports.OpenDetails.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: Mailchimp.Joined<String>?
        public var excludeFields: Mailchimp.Joined<String>?
        public var count: Int64?
        public var offset: Int64?
        public var since: String?
        public var sortField: String?
        public var sortDir: MailchimpContracts4.Reports.OpenDetails.Request.ListQuery.SortDir?
        public var filterBots: Bool?

        public init(
            fields: Mailchimp.Joined<String>? = nil,
            excludeFields: Mailchimp.Joined<String>? = nil,
            count: Int64? = nil,
            offset: Int64? = nil,
            since: String? = nil,
            sortField: String? = nil,
            sortDir: MailchimpContracts4.Reports.OpenDetails.Request.ListQuery.SortDir? = nil,
            filterBots: Bool? = nil
        ) {
            self.fields = fields
            self.excludeFields = excludeFields
            self.count = count
            self.offset = offset
            self.since = since
            self.sortField = sortField
            self.sortDir = sortDir
            self.filterBots = filterBots
        }
    }
}

extension MailchimpContracts4.Reports.OpenDetails.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: Mailchimp.Joined<String>?
        public var excludeFields: Mailchimp.Joined<String>?
        public var filterBots: Bool?

        public init(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil, filterBots: Bool? = nil) {
            self.fields = fields
            self.excludeFields = excludeFields
            self.filterBots = filterBots
        }
    }
}

extension MailchimpContracts4.Reports.OpenDetails {
    public enum Reply {}
}

extension MailchimpContracts4.Reports.OpenDetails.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts4.Reports.OpenDetails.Reply.List.Links]?
        public var campaignId: String?
        public var members: [Mailchimp.OpenActivity]?
        public var totalItems: Int64?
        public var totalOpens: Int64?
        public var totalProxyExcludedOpens: Int64?

        public init(
            links: [MailchimpContracts4.Reports.OpenDetails.Reply.List.Links]? = nil,
            campaignId: String? = nil,
            members: [Mailchimp.OpenActivity]? = nil,
            totalItems: Int64? = nil,
            totalOpens: Int64? = nil,
            totalProxyExcludedOpens: Int64? = nil
        ) {
            self.links = links
            self.campaignId = campaignId
            self.members = members
            self.totalItems = totalItems
            self.totalOpens = totalOpens
            self.totalProxyExcludedOpens = totalProxyExcludedOpens
        }
    }
}

extension MailchimpContracts4.Reports.OpenDetails.Request.ListQuery.SortDir {
    public var description: String { rawValue }
}

extension MailchimpContracts4.Reports.OpenDetails.Request.ListQuery {
    public enum SortDir: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case desc = "DESC"
    }
}

extension MailchimpContracts4.Reports.OpenDetails.Reply.List.Links.Method {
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

extension MailchimpContracts4.Reports.OpenDetails.Reply.List.Links {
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

extension MailchimpContracts4.Reports.OpenDetails.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts4.Reports.OpenDetails.Reply.List.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts4.Reports.OpenDetails.Reply.List.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}
