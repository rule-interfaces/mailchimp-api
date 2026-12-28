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
public import Mailchimp_Types_1

extension MailchimpContracts2.Ecommerce.Stores.Products {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Variants: Variants.Interface, Sendable {
        public protocol Interface {
            func list(
                storeId: String,
                productId: String,
                _ query: MailchimpContracts2.Ecommerce.Stores.Products.Variants.Request.ListQuery
            ) async throws(Mailchimp.Failure) -> MailchimpContracts2.Ecommerce.Stores.Products.Variants.Reply.List
            func create(
                storeId: String,
                productId: String,
                _ request: MailchimpContracts2.Ecommerce.Stores.Products.Variants.Request.Create
            ) async throws(Mailchimp.Failure) -> Mailchimp.ECommerceProductVariant
            func get(
                storeId: String,
                productId: String,
                variantId: String,
                _ query: MailchimpContracts2.Ecommerce.Stores.Products.Variants.Request.GetQuery
            ) async throws(Mailchimp.Failure) -> Mailchimp.ECommerceProductVariant
            func upsert(
                storeId: String,
                productId: String,
                variantId: String,
                _ request: MailchimpContracts2.Ecommerce.Stores.Products.Variants.Request.Upsert
            ) async throws(Mailchimp.Failure) -> Mailchimp.ECommerceProductVariant
            func update(
                storeId: String,
                productId: String,
                variantId: String,
                _ request: MailchimpContracts2.Ecommerce.Stores.Products.Variants.Request.Update
            ) async throws(Mailchimp.Failure) -> Mailchimp.ECommerceProductVariant
            func delete(storeId: String, productId: String, variantId: String) async throws(Mailchimp.Failure)
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Variants: HTTP.Interface {}

extension MailchimpContracts2.Ecommerce.Stores.Products.Variants.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/ecommerce/stores"
        \.storeId
        "products"
        \.productId
        "variants"
        HTTP.Query.form(MailchimpContracts2.Ecommerce.Stores.Products.Variants.Request.ListQuery.self)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Variants.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "3.0/ecommerce/stores"
        \.storeId
        "products"
        \.productId
        "variants"
        HTTP.Body.json(MailchimpContracts2.Ecommerce.Stores.Products.Variants.Request.Create.self)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Variants.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/ecommerce/stores"
        \.storeId
        "products"
        \.productId
        "variants"
        \.variantId
        HTTP.Query.form(MailchimpContracts2.Ecommerce.Stores.Products.Variants.Request.GetQuery.self)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Variants.Upsert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "3.0/ecommerce/stores"
        \.storeId
        "products"
        \.productId
        "variants"
        \.variantId
        HTTP.Body.json(MailchimpContracts2.Ecommerce.Stores.Products.Variants.Request.Upsert.self)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Variants.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "3.0/ecommerce/stores"
        \.storeId
        "products"
        \.productId
        "variants"
        \.variantId
        HTTP.Body.json(MailchimpContracts2.Ecommerce.Stores.Products.Variants.Request.Update.self)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Variants.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "3.0/ecommerce/stores"
        \.storeId
        "products"
        \.productId
        "variants"
        \.variantId
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Variants {
    public enum Request {}
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Variants.Request {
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

extension MailchimpContracts2.Ecommerce.Stores.Products.Variants.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: MailchimpContracts2.Ecommerce.Stores.Products.Variants.Request.Create.Id
        public var title: String
        public var backorders: String?
        public var imageUrl: String?
        public var inventoryQuantity: Int64?
        public var price: MailchimpContracts2.Ecommerce.Stores.Products.Variants.Request.Create.Price?
        public var sku: String?
        public var url: String?
        public var visibility: String?

        public init(
            id: MailchimpContracts2.Ecommerce.Stores.Products.Variants.Request.Create.Id,
            title: String,
            backorders: String? = nil,
            imageUrl: String? = nil,
            inventoryQuantity: Int64? = nil,
            price: MailchimpContracts2.Ecommerce.Stores.Products.Variants.Request.Create.Price? = nil,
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

extension MailchimpContracts2.Ecommerce.Stores.Products.Variants.Request {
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

extension MailchimpContracts2.Ecommerce.Stores.Products.Variants.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upsert: Hashable, Sendable, JSON.Coded {
        public var backorders: String?
        public var id: String?
        public var imageUrl: String?
        public var inventoryQuantity: Int64?
        public var price: MailchimpContracts2.Ecommerce.Stores.Products.Variants.Request.Upsert.Price?
        public var sku: String?
        public var title: String?
        public var url: String?
        public var visibility: String?

        public init(
            backorders: String? = nil,
            id: String? = nil,
            imageUrl: String? = nil,
            inventoryQuantity: Int64? = nil,
            price: MailchimpContracts2.Ecommerce.Stores.Products.Variants.Request.Upsert.Price? = nil,
            sku: String? = nil,
            title: String? = nil,
            url: String? = nil,
            visibility: String? = nil
        ) {
            self.backorders = backorders
            self.id = id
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

extension MailchimpContracts2.Ecommerce.Stores.Products.Variants.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var backorders: String?
        public var imageUrl: String?
        public var inventoryQuantity: Int64?
        public var price: MailchimpContracts2.Ecommerce.Stores.Products.Variants.Request.Update.Price?
        public var sku: String?
        public var title: String?
        public var url: String?
        public var visibility: String?

        public init(
            backorders: String? = nil,
            imageUrl: String? = nil,
            inventoryQuantity: Int64? = nil,
            price: MailchimpContracts2.Ecommerce.Stores.Products.Variants.Request.Update.Price? = nil,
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

extension MailchimpContracts2.Ecommerce.Stores.Products.Variants {
    public enum Reply {}
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Variants.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts2.Ecommerce.Stores.Products.Variants.Reply.List.Links]?
        public var productId: String?
        public var storeId: String?
        public var totalItems: Int64?
        public var variants: [Mailchimp.ECommerceProductVariant]?

        public init(
            links: [MailchimpContracts2.Ecommerce.Stores.Products.Variants.Reply.List.Links]? = nil,
            productId: String? = nil,
            storeId: String? = nil,
            totalItems: Int64? = nil,
            variants: [Mailchimp.ECommerceProductVariant]? = nil
        ) {
            self.links = links
            self.productId = productId
            self.storeId = storeId
            self.totalItems = totalItems
            self.variants = variants
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Variants.Reply.List.Links.Method {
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

extension MailchimpContracts2.Ecommerce.Stores.Products.Variants.Reply.List.Links {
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

extension MailchimpContracts2.Ecommerce.Stores.Products.Variants.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts2.Ecommerce.Stores.Products.Variants.Reply.List.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(
            href: String? = nil,
            method: MailchimpContracts2.Ecommerce.Stores.Products.Variants.Reply.List.Links.Method? = nil,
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

extension MailchimpContracts2.Ecommerce.Stores.Products.Variants.Request.Create.Id {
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

extension MailchimpContracts2.Ecommerce.Stores.Products.Variants.Request.Create.Price {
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

extension MailchimpContracts2.Ecommerce.Stores.Products.Variants.Request.Create {
    public enum Id: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Variants.Request.Create {
    public enum Price: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Variants.Request.Upsert.Price {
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

extension MailchimpContracts2.Ecommerce.Stores.Products.Variants.Request.Upsert {
    public enum Price: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Variants.Request.Update.Price {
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

extension MailchimpContracts2.Ecommerce.Stores.Products.Variants.Request.Update {
    public enum Price: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}
