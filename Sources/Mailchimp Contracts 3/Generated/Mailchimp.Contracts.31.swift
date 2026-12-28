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

extension MailchimpContracts3.Reporting.FacebookAds {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EcommerceProductActivity: EcommerceProductActivity.Interface, Sendable {
        public protocol Interface {
            func list(
                outreachId: String,
                _ query: MailchimpContracts3.Reporting.FacebookAds.EcommerceProductActivity.Request.ListQuery
            ) async throws(Mailchimp.Failure) -> MailchimpContracts3.Reporting.FacebookAds.EcommerceProductActivity.Reply.List
        }
    }
}

extension MailchimpContracts3.Reporting.FacebookAds.EcommerceProductActivity: HTTP.Interface {}

extension MailchimpContracts3.Reporting.FacebookAds.EcommerceProductActivity.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/reporting/facebook-ads"
        \.outreachId
        "ecommerce-product-activity"
        HTTP.Query.form(MailchimpContracts3.Reporting.FacebookAds.EcommerceProductActivity.Request.ListQuery.self)
    }
}

extension MailchimpContracts3.Reporting.FacebookAds.EcommerceProductActivity {
    public enum Request {}
}

extension MailchimpContracts3.Reporting.FacebookAds.EcommerceProductActivity.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: Mailchimp.Joined<String>?
        public var excludeFields: Mailchimp.Joined<String>?
        public var count: Int64?
        public var offset: Int64?
        public var sortField: MailchimpContracts3.Reporting.FacebookAds.EcommerceProductActivity.Request.ListQuery.SortField?

        public init(
            fields: Mailchimp.Joined<String>? = nil,
            excludeFields: Mailchimp.Joined<String>? = nil,
            count: Int64? = nil,
            offset: Int64? = nil,
            sortField: MailchimpContracts3.Reporting.FacebookAds.EcommerceProductActivity.Request.ListQuery.SortField? = nil
        ) {
            self.fields = fields
            self.excludeFields = excludeFields
            self.count = count
            self.offset = offset
            self.sortField = sortField
        }
    }
}

extension MailchimpContracts3.Reporting.FacebookAds.EcommerceProductActivity {
    public enum Reply {}
}

extension MailchimpContracts3.Reporting.FacebookAds.EcommerceProductActivity.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts3.Reporting.FacebookAds.EcommerceProductActivity.Reply.List.Links]?
        public var products: [MailchimpContracts3.Reporting.FacebookAds.EcommerceProductActivity.Reply.List.Products]?
        public var totalItems: Int64?

        public init(
            links: [MailchimpContracts3.Reporting.FacebookAds.EcommerceProductActivity.Reply.List.Links]? = nil,
            products: [MailchimpContracts3.Reporting.FacebookAds.EcommerceProductActivity.Reply.List.Products]? = nil,
            totalItems: Int64? = nil
        ) {
            self.links = links
            self.products = products
            self.totalItems = totalItems
        }
    }
}

extension MailchimpContracts3.Reporting.FacebookAds.EcommerceProductActivity.Request.ListQuery.SortField {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Reporting.FacebookAds.EcommerceProductActivity.Request.ListQuery {
    public enum SortField: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case title
        case totalRevenue = "total_revenue"
        case totalPurchased = "total_purchased"
    }
}

extension MailchimpContracts3.Reporting.FacebookAds.EcommerceProductActivity.Reply.List.Links.Method {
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

extension MailchimpContracts3.Reporting.FacebookAds.EcommerceProductActivity.Reply.List.Links {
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

extension MailchimpContracts3.Reporting.FacebookAds.EcommerceProductActivity.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts3.Reporting.FacebookAds.EcommerceProductActivity.Reply.List.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(
            href: String? = nil,
            method: MailchimpContracts3.Reporting.FacebookAds.EcommerceProductActivity.Reply.List.Links.Method? = nil,
            rel: String? = nil,
            schema: String? = nil,
            targetSchema: String? = nil
        ) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension MailchimpContracts3.Reporting.FacebookAds.EcommerceProductActivity.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Products: Hashable, Sendable, JSON.Coded {
        public var currencyCode: String?
        public var imageUrl: String?
        public var recommendationPurchased: Int64?
        public var recommendationTotal: Int64?
        public var sku: String?
        public var title: String?
        public var totalPurchased: Double?
        public var totalRevenue: Double?

        public init(
            currencyCode: String? = nil,
            imageUrl: String? = nil,
            recommendationPurchased: Int64? = nil,
            recommendationTotal: Int64? = nil,
            sku: String? = nil,
            title: String? = nil,
            totalPurchased: Double? = nil,
            totalRevenue: Double? = nil
        ) {
            self.currencyCode = currencyCode
            self.imageUrl = imageUrl
            self.recommendationPurchased = recommendationPurchased
            self.recommendationTotal = recommendationTotal
            self.sku = sku
            self.title = title
            self.totalPurchased = totalPurchased
            self.totalRevenue = totalRevenue
        }
    }
}
