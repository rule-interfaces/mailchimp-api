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
public import Mailchimp
public import Mailchimp_API_Types

extension MailchimpContracts2.Ecommerce.Stores {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Products: Products.Interface, Sendable {
        public protocol Interface {
            var images: MailchimpContracts2.Ecommerce.Stores.Products.Images { get }
            var variants: MailchimpContracts2.Ecommerce.Stores.Products.Variants { get }
            func list(
                storeId: String,
                _ query: MailchimpContracts2.Ecommerce.Stores.Products.Request.ListQuery
            ) async throws(Mailchimp.Failure) -> MailchimpContracts2.Ecommerce.Stores.Products.Reply.List
            func create(storeId: String, _ request: MailchimpContracts2.Ecommerce.Stores.Products.Request.Create) async throws(Mailchimp.Failure) -> Mailchimp.ECommerceProduct
            func get(storeId: String, productId: String, _ query: MailchimpContracts2.Ecommerce.Stores.Products.Request.GetQuery) async throws(Mailchimp.Failure) -> Mailchimp.ECommerceProduct
            func upsert(storeId: String, productId: String, _ request: MailchimpContracts2.Ecommerce.Stores.Products.Request.Upsert) async throws(Mailchimp.Failure) -> Mailchimp.ECommerceProduct
            func update(storeId: String, productId: String, _ request: MailchimpContracts2.Ecommerce.Stores.Products.Request.Update) async throws(Mailchimp.Failure) -> Mailchimp.ECommerceProduct
            func delete(storeId: String, productId: String) async throws(Mailchimp.Failure)
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products: HTTP.Interface {}

extension MailchimpContracts2.Ecommerce.Stores.Products.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/ecommerce/stores"
        \.storeId
        "products"
        HTTP.Query.form(MailchimpContracts2.Ecommerce.Stores.Products.Request.ListQuery.self)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "3.0/ecommerce/stores"
        \.storeId
        "products"
        HTTP.Body.json(MailchimpContracts2.Ecommerce.Stores.Products.Request.Create.self)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/ecommerce/stores"
        \.storeId
        "products"
        \.productId
        HTTP.Query.form(MailchimpContracts2.Ecommerce.Stores.Products.Request.GetQuery.self)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Upsert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "3.0/ecommerce/stores"
        \.storeId
        "products"
        \.productId
        HTTP.Body.json(MailchimpContracts2.Ecommerce.Stores.Products.Request.Upsert.self)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "3.0/ecommerce/stores"
        \.storeId
        "products"
        \.productId
        HTTP.Body.json(MailchimpContracts2.Ecommerce.Stores.Products.Request.Update.self)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "3.0/ecommerce/stores"
        \.storeId
        "products"
        \.productId
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products {
    public enum Request {}
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Request {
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

extension MailchimpContracts2.Ecommerce.Stores.Products.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: MailchimpContracts2.Ecommerce.Stores.Products.Request.Create.Id
        public var title: String
        public var variants: [MailchimpContracts2.Ecommerce.Stores.Products.Request.Create.Variants]
        public var description: String?
        public var handle: String?
        public var imageUrl: String?
        public var images: [MailchimpContracts2.Ecommerce.Stores.Products.Request.Create.Images]?
        public var publishedAtForeign: String?
        public var type: String?
        public var url: String?
        public var vendor: String?

        public init(
            id: MailchimpContracts2.Ecommerce.Stores.Products.Request.Create.Id,
            title: String,
            variants: [MailchimpContracts2.Ecommerce.Stores.Products.Request.Create.Variants],
            description: String? = nil,
            handle: String? = nil,
            imageUrl: String? = nil,
            images: [MailchimpContracts2.Ecommerce.Stores.Products.Request.Create.Images]? = nil,
            publishedAtForeign: String? = nil,
            type: String? = nil,
            url: String? = nil,
            vendor: String? = nil
        ) {
            self.id = id
            self.title = title
            self.variants = variants
            self.description = description
            self.handle = handle
            self.imageUrl = imageUrl
            self.images = images
            self.publishedAtForeign = publishedAtForeign
            self.type = type
            self.url = url
            self.vendor = vendor
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Request {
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

extension MailchimpContracts2.Ecommerce.Stores.Products.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upsert: Hashable, Sendable, JSON.Coded {
        public var id: MailchimpContracts2.Ecommerce.Stores.Products.Request.Upsert.Id
        public var description: String?
        public var handle: String?
        public var imageUrl: String?
        public var images: [MailchimpContracts2.Ecommerce.Stores.Products.Request.Upsert.Images]?
        public var publishedAtForeign: String?
        public var title: String?
        public var type: String?
        public var url: String?
        public var variants: [MailchimpContracts2.Ecommerce.Stores.Products.Request.Upsert.Variants]?
        public var vendor: String?

        public init(
            id: MailchimpContracts2.Ecommerce.Stores.Products.Request.Upsert.Id,
            description: String? = nil,
            handle: String? = nil,
            imageUrl: String? = nil,
            images: [MailchimpContracts2.Ecommerce.Stores.Products.Request.Upsert.Images]? = nil,
            publishedAtForeign: String? = nil,
            title: String? = nil,
            type: String? = nil,
            url: String? = nil,
            variants: [MailchimpContracts2.Ecommerce.Stores.Products.Request.Upsert.Variants]? = nil,
            vendor: String? = nil
        ) {
            self.id = id
            self.description = description
            self.handle = handle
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

extension MailchimpContracts2.Ecommerce.Stores.Products.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var handle: String?
        public var id: MailchimpContracts2.Ecommerce.Stores.Products.Request.Update.Id?
        public var imageUrl: String?
        public var images: [MailchimpContracts2.Ecommerce.Stores.Products.Request.Update.Images]?
        public var publishedAtForeign: String?
        public var title: String?
        public var type: String?
        public var url: String?
        public var variants: [MailchimpContracts2.Ecommerce.Stores.Products.Request.Update.Variants]?
        public var vendor: String?

        public init(
            description: String? = nil,
            handle: String? = nil,
            id: MailchimpContracts2.Ecommerce.Stores.Products.Request.Update.Id? = nil,
            imageUrl: String? = nil,
            images: [MailchimpContracts2.Ecommerce.Stores.Products.Request.Update.Images]? = nil,
            publishedAtForeign: String? = nil,
            title: String? = nil,
            type: String? = nil,
            url: String? = nil,
            variants: [MailchimpContracts2.Ecommerce.Stores.Products.Request.Update.Variants]? = nil,
            vendor: String? = nil
        ) {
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

extension MailchimpContracts2.Ecommerce.Stores.Products {
    public enum Reply {}
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts2.Ecommerce.Stores.Products.Reply.List.Links]?
        public var products: [Mailchimp.ECommerceProduct]?
        public var storeId: String?
        public var totalItems: Int64?

        public init(links: [MailchimpContracts2.Ecommerce.Stores.Products.Reply.List.Links]? = nil, products: [Mailchimp.ECommerceProduct]? = nil, storeId: String? = nil, totalItems: Int64? = nil) {
            self.links = links
            self.products = products
            self.storeId = storeId
            self.totalItems = totalItems
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Reply.List.Links.Method {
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

extension MailchimpContracts2.Ecommerce.Stores.Products.Reply.List.Links {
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

extension MailchimpContracts2.Ecommerce.Stores.Products.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts2.Ecommerce.Stores.Products.Reply.List.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts2.Ecommerce.Stores.Products.Reply.List.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Request.Create.Id {
    public static var coder: Mailchimp.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Request.Create.Images.VariantIds {
    public static var coder: Mailchimp.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Request.Create.Images {
    public enum VariantIds: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Request.Create.Variants.Id {
    public static var coder: Mailchimp.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Request.Create.Variants.Price {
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

extension MailchimpContracts2.Ecommerce.Stores.Products.Request.Create.Variants {
    public enum Id: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Request.Create.Variants {
    public enum Price: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Request.Create {
    public enum Id: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Images: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var url: String
        public var variantIds: [MailchimpContracts2.Ecommerce.Stores.Products.Request.Create.Images.VariantIds]?

        public init(id: String, url: String, variantIds: [MailchimpContracts2.Ecommerce.Stores.Products.Request.Create.Images.VariantIds]? = nil) {
            self.id = id
            self.url = url
            self.variantIds = variantIds
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Variants: Hashable, Sendable, JSON.Coded {
        public var id: MailchimpContracts2.Ecommerce.Stores.Products.Request.Create.Variants.Id
        public var title: String
        public var backorders: String?
        public var imageUrl: String?
        public var inventoryQuantity: Int64?
        public var price: MailchimpContracts2.Ecommerce.Stores.Products.Request.Create.Variants.Price?
        public var sku: String?
        public var url: String?
        public var visibility: String?

        public init(
            id: MailchimpContracts2.Ecommerce.Stores.Products.Request.Create.Variants.Id,
            title: String,
            backorders: String? = nil,
            imageUrl: String? = nil,
            inventoryQuantity: Int64? = nil,
            price: MailchimpContracts2.Ecommerce.Stores.Products.Request.Create.Variants.Price? = nil,
            sku: String? = nil,
            url: String? = nil,
            visibility: String? = nil
        ) {
            self.id = id
            self.title = title
            self.backorders = backorders
            self.imageUrl = imageUrl
            self.inventoryQuantity = inventoryQuantity
            self.price = price
            self.sku = sku
            self.url = url
            self.visibility = visibility
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Request.Upsert.Id {
    public static var coder: Mailchimp.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Request.Upsert.Images.VariantIds {
    public static var coder: Mailchimp.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Request.Upsert.Images {
    public enum VariantIds: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Request.Upsert.Variants.Id {
    public static var coder: Mailchimp.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Request.Upsert.Variants.Price {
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

extension MailchimpContracts2.Ecommerce.Stores.Products.Request.Upsert.Variants {
    public enum Id: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Request.Upsert.Variants {
    public enum Price: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Request.Upsert {
    public enum Id: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Request.Upsert {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Images: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var url: String
        public var variantIds: [MailchimpContracts2.Ecommerce.Stores.Products.Request.Upsert.Images.VariantIds]?

        public init(id: String, url: String, variantIds: [MailchimpContracts2.Ecommerce.Stores.Products.Request.Upsert.Images.VariantIds]? = nil) {
            self.id = id
            self.url = url
            self.variantIds = variantIds
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Request.Upsert {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Variants: Hashable, Sendable, JSON.Coded {
        public var id: MailchimpContracts2.Ecommerce.Stores.Products.Request.Upsert.Variants.Id
        public var title: String
        public var backorders: String?
        public var imageUrl: String?
        public var inventoryQuantity: Int64?
        public var price: MailchimpContracts2.Ecommerce.Stores.Products.Request.Upsert.Variants.Price?
        public var sku: String?
        public var url: String?
        public var visibility: String?

        public init(
            id: MailchimpContracts2.Ecommerce.Stores.Products.Request.Upsert.Variants.Id,
            title: String,
            backorders: String? = nil,
            imageUrl: String? = nil,
            inventoryQuantity: Int64? = nil,
            price: MailchimpContracts2.Ecommerce.Stores.Products.Request.Upsert.Variants.Price? = nil,
            sku: String? = nil,
            url: String? = nil,
            visibility: String? = nil
        ) {
            self.id = id
            self.title = title
            self.backorders = backorders
            self.imageUrl = imageUrl
            self.inventoryQuantity = inventoryQuantity
            self.price = price
            self.sku = sku
            self.url = url
            self.visibility = visibility
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Request.Update.Id {
    public static var coder: Mailchimp.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Request.Update.Images.VariantIds {
    public static var coder: Mailchimp.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Request.Update.Images {
    public enum VariantIds: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Request.Update.Variants.Price {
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

extension MailchimpContracts2.Ecommerce.Stores.Products.Request.Update.Variants {
    public enum Price: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Request.Update {
    public enum Id: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Images: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var url: String?
        public var variantIds: [MailchimpContracts2.Ecommerce.Stores.Products.Request.Update.Images.VariantIds]?

        public init(id: String? = nil, url: String? = nil, variantIds: [MailchimpContracts2.Ecommerce.Stores.Products.Request.Update.Images.VariantIds]? = nil) {
            self.id = id
            self.url = url
            self.variantIds = variantIds
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Variants: Hashable, Sendable, JSON.Coded {
        public var backorders: String?
        public var imageUrl: String?
        public var inventoryQuantity: Int64?
        public var price: MailchimpContracts2.Ecommerce.Stores.Products.Request.Update.Variants.Price?
        public var sku: String?
        public var title: String?
        public var url: String?
        public var visibility: String?

        public init(
            backorders: String? = nil,
            imageUrl: String? = nil,
            inventoryQuantity: Int64? = nil,
            price: MailchimpContracts2.Ecommerce.Stores.Products.Request.Update.Variants.Price? = nil,
            sku: String? = nil,
            title: String? = nil,
            url: String? = nil,
            visibility: String? = nil
        ) {
            self.backorders = backorders
            self.imageUrl = imageUrl
            self.inventoryQuantity = inventoryQuantity
            self.price = price
            self.sku = sku
            self.title = title
            self.url = url
            self.visibility = visibility
        }
    }
}
