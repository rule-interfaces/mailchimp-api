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
    public struct ECommerceProduct: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [Mailchimp.ECommerceProduct.Links]?
        public var currencyCode: String?
        public var description: String?
        public var handle: String?
        public var id: String?
        public var imageUrl: String?
        public var images: [Mailchimp.ECommerceProduct.Images]?
        public var publishedAtForeign: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var title: String?
        public var type: String?
        public var url: String?
        public var variants: [Mailchimp.ECommerceProductVariant]?
        public var vendor: String?

        public init(
            links: [Mailchimp.ECommerceProduct.Links]? = nil,
            currencyCode: String? = nil,
            description: String? = nil,
            handle: String? = nil,
            id: String? = nil,
            imageUrl: String? = nil,
            images: [Mailchimp.ECommerceProduct.Images]? = nil,
            publishedAtForeign: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            title: String? = nil,
            type: String? = nil,
            url: String? = nil,
            variants: [Mailchimp.ECommerceProductVariant]? = nil,
            vendor: String? = nil
        ) {
            self.links = links
            self.currencyCode = currencyCode
            self.description = description
            self.handle = handle
            self.id = id
            self.imageUrl = imageUrl
            self.images = images
            self.publishedAtForeign = publishedAtForeign
            self.title = title
            self.type = type
            self.url = url
            self.variants = variants
            self.vendor = vendor
        }
    }
}

extension Mailchimp.ECommerceProduct.Links.Method {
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

extension Mailchimp.ECommerceProduct.Links {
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

extension Mailchimp.ECommerceProduct.Images.Links.Method {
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

extension Mailchimp.ECommerceProduct.Images.Links {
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

extension Mailchimp.ECommerceProduct.Images {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: Mailchimp.ECommerceProduct.Images.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: Mailchimp.ECommerceProduct.Images.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension Mailchimp.ECommerceProduct {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: Mailchimp.ECommerceProduct.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: Mailchimp.ECommerceProduct.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension Mailchimp.ECommerceProduct {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Images: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [Mailchimp.ECommerceProduct.Images.Links]?
        public var id: String?
        public var url: String?
        public var variantIds: [String]?

        public init(links: [Mailchimp.ECommerceProduct.Images.Links]? = nil, id: String? = nil, url: String? = nil, variantIds: [String]? = nil) {
            self.links = links
            self.id = id
            self.url = url
            self.variantIds = variantIds
        }
    }
}
