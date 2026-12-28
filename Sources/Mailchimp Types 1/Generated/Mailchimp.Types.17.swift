import Coder_Macros
public import JSON
public import JSON_Macros
public import Mailchimp_Publications

extension Mailchimp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ECommerceOrderLineItem: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [Mailchimp.ECommerceOrderLineItem.Links]?
        public var discount: Double?
        public var id: String?
        public var imageUrl: String?
        public var price: Mailchimp.ECommerceOrderLineItem.Price?
        public var productId: String?
        public var productTitle: String?
        public var productVariantId: String?
        public var productVariantTitle: String?
        public var quantity: Int64?

        public init(
            links: [Mailchimp.ECommerceOrderLineItem.Links]? = nil,
            discount: Double? = nil,
            id: String? = nil,
            imageUrl: String? = nil,
            price: Mailchimp.ECommerceOrderLineItem.Price? = nil,
            productId: String? = nil,
            productTitle: String? = nil,
            productVariantId: String? = nil,
            productVariantTitle: String? = nil,
            quantity: Int64? = nil
        ) {
            self.links = links
            self.discount = discount
            self.id = id
            self.imageUrl = imageUrl
            self.price = price
            self.productId = productId
            self.productTitle = productTitle
            self.productVariantId = productVariantId
            self.productVariantTitle = productVariantTitle
            self.quantity = quantity
        }
    }
}

extension Mailchimp.ECommerceOrderLineItem.Links.Method {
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

extension Mailchimp.ECommerceOrderLineItem.Links {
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

extension Mailchimp.ECommerceOrderLineItem.Price {
    public static var coder: Mailchimp.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Mailchimp.ECommerceOrderLineItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: Mailchimp.ECommerceOrderLineItem.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: Mailchimp.ECommerceOrderLineItem.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension Mailchimp.ECommerceOrderLineItem {
    public enum Price: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}
