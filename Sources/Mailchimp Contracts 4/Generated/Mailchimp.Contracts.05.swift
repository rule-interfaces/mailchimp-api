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

extension MailchimpContracts4.Reports {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DomainPerformance: DomainPerformance.Interface, Sendable {
        public protocol Interface {
            func list(
                campaignId: String,
                _ query: MailchimpContracts4.Reports.DomainPerformance.Request.ListQuery
            ) async throws(Mailchimp.Failure) -> MailchimpContracts4.Reports.DomainPerformance.Reply.List
        }
    }
}

extension MailchimpContracts4.Reports.DomainPerformance: HTTP.Interface {}

extension MailchimpContracts4.Reports.DomainPerformance.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/reports"
        \.campaignId
        "domain-performance"
        HTTP.Query.form(MailchimpContracts4.Reports.DomainPerformance.Request.ListQuery.self)
    }
}

extension MailchimpContracts4.Reports.DomainPerformance {
    public enum Request {}
}

extension MailchimpContracts4.Reports.DomainPerformance.Request {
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

extension MailchimpContracts4.Reports.DomainPerformance {
    public enum Reply {}
}

extension MailchimpContracts4.Reports.DomainPerformance.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts4.Reports.DomainPerformance.Reply.List.Links]?
        public var campaignId: String?
        public var domains: [MailchimpContracts4.Reports.DomainPerformance.Reply.List.Domains]?
        public var totalItems: Int64?
        public var totalSent: Int64?

        public init(
            links: [MailchimpContracts4.Reports.DomainPerformance.Reply.List.Links]? = nil,
            campaignId: String? = nil,
            domains: [MailchimpContracts4.Reports.DomainPerformance.Reply.List.Domains]? = nil,
            totalItems: Int64? = nil,
            totalSent: Int64? = nil
        ) {
            self.links = links
            self.campaignId = campaignId
            self.domains = domains
            self.totalItems = totalItems
            self.totalSent = totalSent
        }
    }
}

extension MailchimpContracts4.Reports.DomainPerformance.Reply.List.Links.Method {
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

extension MailchimpContracts4.Reports.DomainPerformance.Reply.List.Links {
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

extension MailchimpContracts4.Reports.DomainPerformance.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts4.Reports.DomainPerformance.Reply.List.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts4.Reports.DomainPerformance.Reply.List.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension MailchimpContracts4.Reports.DomainPerformance.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Domains: Hashable, Sendable, JSON.Coded {
        public var bounces: Int64?
        public var bouncesPct: Double?
        public var clicks: Int64?
        public var clicksPct: Double?
        public var delivered: Int64?
        public var domain: String?
        public var emailsPct: Double?
        public var emailsSent: Int64?
        public var opens: Int64?
        public var opensPct: Double?
        public var unsubs: Int64?
        public var unsubsPct: Double?

        public init(
            bounces: Int64? = nil,
            bouncesPct: Double? = nil,
            clicks: Int64? = nil,
            clicksPct: Double? = nil,
            delivered: Int64? = nil,
            domain: String? = nil,
            emailsPct: Double? = nil,
            emailsSent: Int64? = nil,
            opens: Int64? = nil,
            opensPct: Double? = nil,
            unsubs: Int64? = nil,
            unsubsPct: Double? = nil
        ) {
            self.bounces = bounces
            self.bouncesPct = bouncesPct
            self.clicks = clicks
            self.clicksPct = clicksPct
            self.delivered = delivered
            self.domain = domain
            self.emailsPct = emailsPct
            self.emailsSent = emailsSent
            self.opens = opens
            self.opensPct = opensPct
            self.unsubs = unsubs
            self.unsubsPct = unsubsPct
        }
    }
}
