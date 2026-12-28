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

extension MailchimpContracts4.Reports {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ClickDetails: ClickDetails.Interface, Sendable {
        public protocol Interface {
            var members: MailchimpContracts4.Reports.ClickDetails.Members { get }
            func list(campaignId: String, _ query: MailchimpContracts4.Reports.ClickDetails.Request.ListQuery) async throws(Mailchimp.Failure) -> MailchimpContracts4.Reports.ClickDetails.Reply.List
            func get(campaignId: String, linkId: String, _ query: MailchimpContracts4.Reports.ClickDetails.Request.GetQuery) async throws(Mailchimp.Failure) -> Mailchimp.ClickDetailReport
        }
    }
}

extension MailchimpContracts4.Reports.ClickDetails: HTTP.Interface {}

extension MailchimpContracts4.Reports.ClickDetails.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/reports"
        \.campaignId
        "click-details"
        HTTP.Query.form(MailchimpContracts4.Reports.ClickDetails.Request.ListQuery.self)
    }
}

extension MailchimpContracts4.Reports.ClickDetails.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/reports"
        \.campaignId
        "click-details"
        \.linkId
        HTTP.Query.form(MailchimpContracts4.Reports.ClickDetails.Request.GetQuery.self)
    }
}

extension MailchimpContracts4.Reports.ClickDetails {
    public enum Request {}
}

extension MailchimpContracts4.Reports.ClickDetails.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: Mailchimp.Joined<String>?
        public var excludeFields: Mailchimp.Joined<String>?
        public var count: Int64?
        public var offset: Int64?
        public var sortField: MailchimpContracts4.Reports.ClickDetails.Request.ListQuery.SortField?
        public var sortDir: MailchimpContracts4.Reports.ClickDetails.Request.ListQuery.SortDir?
        public var filterBots: Bool?

        public init(
            fields: Mailchimp.Joined<String>? = nil,
            excludeFields: Mailchimp.Joined<String>? = nil,
            count: Int64? = nil,
            offset: Int64? = nil,
            sortField: MailchimpContracts4.Reports.ClickDetails.Request.ListQuery.SortField? = nil,
            sortDir: MailchimpContracts4.Reports.ClickDetails.Request.ListQuery.SortDir? = nil,
            filterBots: Bool? = nil
        ) {
            self.fields = fields
            self.excludeFields = excludeFields
            self.count = count
            self.offset = offset
            self.sortField = sortField
            self.sortDir = sortDir
            self.filterBots = filterBots
        }
    }
}

extension MailchimpContracts4.Reports.ClickDetails.Request {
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

extension MailchimpContracts4.Reports.ClickDetails {
    public enum Reply {}
}

extension MailchimpContracts4.Reports.ClickDetails.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts4.Reports.ClickDetails.Reply.List.Links]?
        public var campaignId: String?
        public var totalItems: Int64?
        public var urlsClicked: [Mailchimp.ClickDetailReport]?

        public init(links: [MailchimpContracts4.Reports.ClickDetails.Reply.List.Links]? = nil, campaignId: String? = nil, totalItems: Int64? = nil, urlsClicked: [Mailchimp.ClickDetailReport]? = nil) {
            self.links = links
            self.campaignId = campaignId
            self.totalItems = totalItems
            self.urlsClicked = urlsClicked
        }
    }
}

extension MailchimpContracts4.Reports.ClickDetails.Request.ListQuery.SortField {
    public var description: String { rawValue }
}

extension MailchimpContracts4.Reports.ClickDetails.Request.ListQuery.SortDir {
    public var description: String { rawValue }
}

extension MailchimpContracts4.Reports.ClickDetails.Request.ListQuery {
    public enum SortField: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case totalClicks = "total_clicks"
        case uniqueClicks = "unique_clicks"
    }
}

extension MailchimpContracts4.Reports.ClickDetails.Request.ListQuery {
    public enum SortDir: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case desc = "DESC"
    }
}

extension MailchimpContracts4.Reports.ClickDetails.Reply.List.Links.Method {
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

extension MailchimpContracts4.Reports.ClickDetails.Reply.List.Links {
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

extension MailchimpContracts4.Reports.ClickDetails.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts4.Reports.ClickDetails.Reply.List.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts4.Reports.ClickDetails.Reply.List.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}
