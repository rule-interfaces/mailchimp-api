public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Mailchimp_Publications

extension Mailchimp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ECommerceProductVariant: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [Mailchimp.ECommerceProductVariant.Links]?
        public var backorders: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var imageUrl: String?
        public var inventoryQuantity: Int64?
        public var price: Double?
        public var sku: String?
        public var title: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: String?
        public var visibility: String?

        public init(
            links: [Mailchimp.ECommerceProductVariant.Links]? = nil,
            backorders: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            imageUrl: String? = nil,
            inventoryQuantity: Int64? = nil,
            price: Double? = nil,
            sku: String? = nil,
            title: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: String? = nil,
            visibility: String? = nil
        ) {
            self.links = links
            self.backorders = backorders
            self.createdAt = createdAt
            self.id = id
            self.imageUrl = imageUrl
            self.inventoryQuantity = inventoryQuantity
            self.price = price
            self.sku = sku
            self.title = title
            self.updatedAt = updatedAt
            self.url = url
            self.visibility = visibility
        }
    }
}

extension Mailchimp.ECommerceProductVariant.Links.Method {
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

extension Mailchimp.ECommerceProductVariant.Links {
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

extension Mailchimp.ECommerceProductVariant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: Mailchimp.ECommerceProductVariant.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: Mailchimp.ECommerceProductVariant.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}
