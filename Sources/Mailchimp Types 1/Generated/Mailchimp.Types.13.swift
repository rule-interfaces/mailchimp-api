import Coder_Macros
public import JSON
public import JSON_Macros
public import Mailchimp_Publications

extension Mailchimp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ECommerceCartLineItem: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [Mailchimp.ECommerceCartLineItem.Links]?
        public var id: String?
        public var price: Double?
        public var productId: String?
        public var productTitle: String?
        public var productVariantId: String?
        public var productVariantTitle: String?
        public var quantity: Int64?

        public init(
            links: [Mailchimp.ECommerceCartLineItem.Links]? = nil,
            id: String? = nil,
            price: Double? = nil,
            productId: String? = nil,
            productTitle: String? = nil,
            productVariantId: String? = nil,
            productVariantTitle: String? = nil,
            quantity: Int64? = nil
        ) {
            self.links = links
            self.id = id
            self.price = price
            self.productId = productId
            self.productTitle = productTitle
            self.productVariantId = productVariantId
            self.productVariantTitle = productVariantTitle
            self.quantity = quantity
        }
    }
}

extension Mailchimp.ECommerceCartLineItem.Links.Method {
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

extension Mailchimp.ECommerceCartLineItem.Links {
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

extension Mailchimp.ECommerceCartLineItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: Mailchimp.ECommerceCartLineItem.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: Mailchimp.ECommerceCartLineItem.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}
