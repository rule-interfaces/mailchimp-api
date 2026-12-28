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
    public struct Locations: Locations.Interface, Sendable {
        public protocol Interface {
            func list(campaignId: String, _ query: MailchimpContracts4.Reports.Locations.Request.ListQuery) async throws(Mailchimp.Failure) -> MailchimpContracts4.Reports.Locations.Reply.List
        }
    }
}

extension MailchimpContracts4.Reports.Locations: HTTP.Interface {}

extension MailchimpContracts4.Reports.Locations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/reports"
        \.campaignId
        "locations"
        HTTP.Query.form(MailchimpContracts4.Reports.Locations.Request.ListQuery.self)
    }
}

extension MailchimpContracts4.Reports.Locations {
    public enum Request {}
}

extension MailchimpContracts4.Reports.Locations.Request {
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

extension MailchimpContracts4.Reports.Locations {
    public enum Reply {}
}

extension MailchimpContracts4.Reports.Locations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts4.Reports.Locations.Reply.List.Links]?
        public var campaignId: String?
        public var locations: [MailchimpContracts4.Reports.Locations.Reply.List.Locations]?
        public var totalItems: Int64?

        public init(
            links: [MailchimpContracts4.Reports.Locations.Reply.List.Links]? = nil,
            campaignId: String? = nil,
            locations: [MailchimpContracts4.Reports.Locations.Reply.List.Locations]? = nil,
            totalItems: Int64? = nil
        ) {
            self.links = links
            self.campaignId = campaignId
            self.locations = locations
            self.totalItems = totalItems
        }
    }
}

extension MailchimpContracts4.Reports.Locations.Reply.List.Links.Method {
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

extension MailchimpContracts4.Reports.Locations.Reply.List.Links {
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

extension MailchimpContracts4.Reports.Locations.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts4.Reports.Locations.Reply.List.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts4.Reports.Locations.Reply.List.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension MailchimpContracts4.Reports.Locations.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Locations: Hashable, Sendable, JSON.Coded {
        public var countryCode: String?
        public var opens: Int64?
        public var proxyExcludedOpens: Int64?
        public var region: String?
        public var regionName: String?

        public init(countryCode: String? = nil, opens: Int64? = nil, proxyExcludedOpens: Int64? = nil, region: String? = nil, regionName: String? = nil) {
            self.countryCode = countryCode
            self.opens = opens
            self.proxyExcludedOpens = proxyExcludedOpens
            self.region = region
            self.regionName = regionName
        }
    }
}
