public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Mailchimp_Publications
public import Mailchimp_Types_1

extension Mailchimp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ECommerceCart: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [Mailchimp.ECommerceCart.Links]?
        public var campaignId: String?
        public var checkoutUrl: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var currencyCode: String?
        public var customer: Mailchimp.ECommerceCustomer?
        public var id: String?
        public var lines: [Mailchimp.ECommerceCartLineItem]?
        public var orderTotal: Double?
        public var taxTotal: Double?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            links: [Mailchimp.ECommerceCart.Links]? = nil,
            campaignId: String? = nil,
            checkoutUrl: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            currencyCode: String? = nil,
            customer: Mailchimp.ECommerceCustomer? = nil,
            id: String? = nil,
            lines: [Mailchimp.ECommerceCartLineItem]? = nil,
            orderTotal: Double? = nil,
            taxTotal: Double? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.links = links
            self.campaignId = campaignId
            self.checkoutUrl = checkoutUrl
            self.createdAt = createdAt
            self.currencyCode = currencyCode
            self.customer = customer
            self.id = id
            self.lines = lines
            self.orderTotal = orderTotal
            self.taxTotal = taxTotal
            self.updatedAt = updatedAt
        }
    }
}

extension Mailchimp.ECommerceCart.Links.Method {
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

extension Mailchimp.ECommerceCart.Links {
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

extension Mailchimp.ECommerceCart {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: Mailchimp.ECommerceCart.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: Mailchimp.ECommerceCart.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}
