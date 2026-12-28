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
public import Mailchimp_Types_1

extension MailchimpContracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reports: Reports.Interface, Sendable {
        public protocol Interface {
            var abuseReports: MailchimpContracts4.Reports.AbuseReports { get }
            var advice: MailchimpContracts4.Reports.Advice { get }
            var clickDetails: MailchimpContracts4.Reports.ClickDetails { get }
            var domainPerformance: MailchimpContracts4.Reports.DomainPerformance { get }
            var ecommerceProductActivity: MailchimpContracts4.Reports.EcommerceProductActivity { get }
            var eepurl: MailchimpContracts4.Reports.Eepurl { get }
            var emailActivity: MailchimpContracts4.Reports.EmailActivity { get }
            var locations: MailchimpContracts4.Reports.Locations { get }
            var openDetails: MailchimpContracts4.Reports.OpenDetails { get }
            var sentTo: MailchimpContracts4.Reports.SentTo { get }
            var subReports: MailchimpContracts4.Reports.SubReports { get }
            var unsubscribed: MailchimpContracts4.Reports.Unsubscribed { get }
            func list(_ query: MailchimpContracts4.Reports.Request.ListQuery) async throws(Mailchimp.Failure) -> MailchimpContracts4.Reports.Reply.List
            func get(campaignId: String, _ query: MailchimpContracts4.Reports.Request.GetQuery) async throws(Mailchimp.Failure) -> Mailchimp.CampaignReport
        }
    }
}

extension MailchimpContracts4.Reports: HTTP.Interface {}

extension MailchimpContracts4.Reports.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/reports"
        HTTP.Query.form(MailchimpContracts4.Reports.Request.ListQuery.self)
    }
}

extension MailchimpContracts4.Reports.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/reports"
        \.campaignId
        HTTP.Query.form(MailchimpContracts4.Reports.Request.GetQuery.self)
    }
}

extension MailchimpContracts4.Reports {
    public enum Request {}
}

extension MailchimpContracts4.Reports.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: Mailchimp.Joined<String>?
        public var excludeFields: Mailchimp.Joined<String>?
        public var count: Int64?
        public var offset: Int64?
        public var type: MailchimpContracts4.Reports.Request.ListQuery.TypeValue?
        public var beforeSendTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sinceSendTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            fields: Mailchimp.Joined<String>? = nil,
            excludeFields: Mailchimp.Joined<String>? = nil,
            count: Int64? = nil,
            offset: Int64? = nil,
            type: MailchimpContracts4.Reports.Request.ListQuery.TypeValue? = nil,
            beforeSendTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sinceSendTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.fields = fields
            self.excludeFields = excludeFields
            self.count = count
            self.offset = offset
            self.type = type
            self.beforeSendTime = beforeSendTime
            self.sinceSendTime = sinceSendTime
        }
    }
}

extension MailchimpContracts4.Reports.Request {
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

extension MailchimpContracts4.Reports {
    public enum Reply {}
}

extension MailchimpContracts4.Reports.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts4.Reports.Reply.List.Links]?
        public var reports: [Mailchimp.CampaignReport]?
        public var totalItems: Int64?

        public init(links: [MailchimpContracts4.Reports.Reply.List.Links]? = nil, reports: [Mailchimp.CampaignReport]? = nil, totalItems: Int64? = nil) {
            self.links = links
            self.reports = reports
            self.totalItems = totalItems
        }
    }
}

extension MailchimpContracts4.Reports.Request.ListQuery.TypeValue {
    public var description: String { rawValue }
}

extension MailchimpContracts4.Reports.Request.ListQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case regular
        case plaintext
        case absplit
        case rss
        case variate
    }
}

extension MailchimpContracts4.Reports.Reply.List.Links.Method {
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

extension MailchimpContracts4.Reports.Reply.List.Links {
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

extension MailchimpContracts4.Reports.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts4.Reports.Reply.List.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts4.Reports.Reply.List.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}
