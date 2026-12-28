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

extension MailchimpContracts3.Reporting {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FacebookAds: FacebookAds.Interface, Sendable {
        public protocol Interface {
            var ecommerceProductActivity: MailchimpContracts3.Reporting.FacebookAds.EcommerceProductActivity { get }
            func list(_ query: MailchimpContracts3.Reporting.FacebookAds.Request.ListQuery) async throws(Mailchimp.Failure) -> MailchimpContracts3.Reporting.FacebookAds.Reply.List
            func get(outreachId: String, _ query: MailchimpContracts3.Reporting.FacebookAds.Request.GetQuery) async throws(Mailchimp.Failure) -> Mailchimp.ReportingFacebookAd
        }
    }
}

extension MailchimpContracts3.Reporting.FacebookAds: HTTP.Interface {}

extension MailchimpContracts3.Reporting.FacebookAds.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/reporting/facebook-ads"
        HTTP.Query.form(MailchimpContracts3.Reporting.FacebookAds.Request.ListQuery.self)
    }
}

extension MailchimpContracts3.Reporting.FacebookAds.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/reporting/facebook-ads"
        \.outreachId
        HTTP.Query.form(MailchimpContracts3.Reporting.FacebookAds.Request.GetQuery.self)
    }
}

extension MailchimpContracts3.Reporting.FacebookAds {
    public enum Request {}
}

extension MailchimpContracts3.Reporting.FacebookAds.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: Mailchimp.Joined<String>?
        public var excludeFields: Mailchimp.Joined<String>?
        public var count: Int64?
        public var offset: Int64?
        public var sortField: MailchimpContracts3.Reporting.FacebookAds.Request.ListQuery.SortField?
        public var sortDir: MailchimpContracts3.Reporting.FacebookAds.Request.ListQuery.SortDir?

        public init(
            fields: Mailchimp.Joined<String>? = nil,
            excludeFields: Mailchimp.Joined<String>? = nil,
            count: Int64? = nil,
            offset: Int64? = nil,
            sortField: MailchimpContracts3.Reporting.FacebookAds.Request.ListQuery.SortField? = nil,
            sortDir: MailchimpContracts3.Reporting.FacebookAds.Request.ListQuery.SortDir? = nil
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

extension MailchimpContracts3.Reporting.FacebookAds.Request {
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

extension MailchimpContracts3.Reporting.FacebookAds {
    public enum Reply {}
}

extension MailchimpContracts3.Reporting.FacebookAds.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts3.Reporting.FacebookAds.Reply.List.Links]?
        public var facebookAds: [Mailchimp.ReportingFacebookAd]?
        public var totalItems: Int64?

        public init(links: [MailchimpContracts3.Reporting.FacebookAds.Reply.List.Links]? = nil, facebookAds: [Mailchimp.ReportingFacebookAd]? = nil, totalItems: Int64? = nil) {
            self.links = links
            self.facebookAds = facebookAds
            self.totalItems = totalItems
        }
    }
}

extension MailchimpContracts3.Reporting.FacebookAds.Request.ListQuery.SortField {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Reporting.FacebookAds.Request.ListQuery.SortDir {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Reporting.FacebookAds.Request.ListQuery {
    public enum SortField: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case createdAt = "created_at"
        case updatedAt = "updated_at"
        case endTime = "end_time"
    }
}

extension MailchimpContracts3.Reporting.FacebookAds.Request.ListQuery {
    public enum SortDir: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case desc = "DESC"
    }
}

extension MailchimpContracts3.Reporting.FacebookAds.Reply.List.Links.Method {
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

extension MailchimpContracts3.Reporting.FacebookAds.Reply.List.Links {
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

extension MailchimpContracts3.Reporting.FacebookAds.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts3.Reporting.FacebookAds.Reply.List.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts3.Reporting.FacebookAds.Reply.List.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}
