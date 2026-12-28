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

extension MailchimpContracts2.Ecommerce.Stores {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Carts: Carts.Interface, Sendable {
        public protocol Interface {
            var lines: MailchimpContracts2.Ecommerce.Stores.Carts.Lines { get }
            func list(storeId: String, _ query: MailchimpContracts2.Ecommerce.Stores.Carts.Request.ListQuery) async throws(Mailchimp.Failure) -> MailchimpContracts2.Ecommerce.Stores.Carts.Reply.List
            func create(storeId: String, _ request: MailchimpContracts2.Ecommerce.Stores.Carts.Request.Create) async throws(Mailchimp.Failure) -> Mailchimp.ECommerceCart
            func get(storeId: String, cartId: String, _ query: MailchimpContracts2.Ecommerce.Stores.Carts.Request.GetQuery) async throws(Mailchimp.Failure) -> Mailchimp.ECommerceCart
            func update(storeId: String, cartId: String, _ request: MailchimpContracts2.Ecommerce.Stores.Carts.Request.Update) async throws(Mailchimp.Failure) -> Mailchimp.ECommerceCart
            func delete(storeId: String, cartId: String) async throws(Mailchimp.Failure)
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Carts: HTTP.Interface {}

extension MailchimpContracts2.Ecommerce.Stores.Carts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/ecommerce/stores"
        \.storeId
        "carts"
        HTTP.Query.form(MailchimpContracts2.Ecommerce.Stores.Carts.Request.ListQuery.self)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Carts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "3.0/ecommerce/stores"
        \.storeId
        "carts"
        HTTP.Body.json(MailchimpContracts2.Ecommerce.Stores.Carts.Request.Create.self)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Carts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/ecommerce/stores"
        \.storeId
        "carts"
        \.cartId
        HTTP.Query.form(MailchimpContracts2.Ecommerce.Stores.Carts.Request.GetQuery.self)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Carts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "3.0/ecommerce/stores"
        \.storeId
        "carts"
        \.cartId
        HTTP.Body.json(MailchimpContracts2.Ecommerce.Stores.Carts.Request.Update.self)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Carts.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "3.0/ecommerce/stores"
        \.storeId
        "carts"
        \.cartId
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Carts {
    public enum Request {}
}

extension MailchimpContracts2.Ecommerce.Stores.Carts.Request {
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

extension MailchimpContracts2.Ecommerce.Stores.Carts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var currencyCode: String
        public var customer: Mailchimp.EcommerceStoresCartsPost
        public var id: MailchimpContracts2.Ecommerce.Stores.Carts.Request.Create.Id
        public var lines: [MailchimpContracts2.Ecommerce.Stores.Carts.Request.Create.Lines]
        public var orderTotal: MailchimpContracts2.Ecommerce.Stores.Carts.Request.Create.OrderTotal
        public var campaignId: String?
        public var checkoutUrl: String?
        public var taxTotal: MailchimpContracts2.Ecommerce.Stores.Carts.Request.Create.TaxTotal?

        public init(
            currencyCode: String,
            customer: Mailchimp.EcommerceStoresCartsPost,
            id: MailchimpContracts2.Ecommerce.Stores.Carts.Request.Create.Id,
            lines: [MailchimpContracts2.Ecommerce.Stores.Carts.Request.Create.Lines],
            orderTotal: MailchimpContracts2.Ecommerce.Stores.Carts.Request.Create.OrderTotal,
            campaignId: String? = nil,
            checkoutUrl: String? = nil,
            taxTotal: MailchimpContracts2.Ecommerce.Stores.Carts.Request.Create.TaxTotal? = nil
        ) {
            self.currencyCode = currencyCode
            self.customer = customer
            self.id = id
            self.lines = lines
            self.orderTotal = orderTotal
            self.campaignId = campaignId
            self.checkoutUrl = checkoutUrl
            self.taxTotal = taxTotal
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Carts.Request {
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

extension MailchimpContracts2.Ecommerce.Stores.Carts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var campaignId: String?
        public var checkoutUrl: String?
        public var currencyCode: String?
        public var customer: Mailchimp.EcommerceStoresCartsPatch?
        public var id: MailchimpContracts2.Ecommerce.Stores.Carts.Request.Update.Id?
        public var lines: [MailchimpContracts2.Ecommerce.Stores.Carts.Request.Update.Lines]?
        public var orderTotal: MailchimpContracts2.Ecommerce.Stores.Carts.Request.Update.OrderTotal?
        public var taxTotal: MailchimpContracts2.Ecommerce.Stores.Carts.Request.Update.TaxTotal?

        public init(
            campaignId: String? = nil,
            checkoutUrl: String? = nil,
            currencyCode: String? = nil,
            customer: Mailchimp.EcommerceStoresCartsPatch? = nil,
            id: MailchimpContracts2.Ecommerce.Stores.Carts.Request.Update.Id? = nil,
            lines: [MailchimpContracts2.Ecommerce.Stores.Carts.Request.Update.Lines]? = nil,
            orderTotal: MailchimpContracts2.Ecommerce.Stores.Carts.Request.Update.OrderTotal? = nil,
            taxTotal: MailchimpContracts2.Ecommerce.Stores.Carts.Request.Update.TaxTotal? = nil
        ) {
            self.campaignId = campaignId
            self.checkoutUrl = checkoutUrl
            self.currencyCode = currencyCode
            self.customer = customer
            self.id = id
            self.lines = lines
            self.orderTotal = orderTotal
            self.taxTotal = taxTotal
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Carts {
    public enum Reply {}
}

extension MailchimpContracts2.Ecommerce.Stores.Carts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts2.Ecommerce.Stores.Carts.Reply.List.Links]?
        public var carts: [Mailchimp.ECommerceCart]?
        public var storeId: String?
        public var totalItems: Int64?

        public init(links: [MailchimpContracts2.Ecommerce.Stores.Carts.Reply.List.Links]? = nil, carts: [Mailchimp.ECommerceCart]? = nil, storeId: String? = nil, totalItems: Int64? = nil) {
            self.links = links
            self.carts = carts
            self.storeId = storeId
            self.totalItems = totalItems
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Carts.Reply.List.Links.Method {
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

extension MailchimpContracts2.Ecommerce.Stores.Carts.Reply.List.Links {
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

extension MailchimpContracts2.Ecommerce.Stores.Carts.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts2.Ecommerce.Stores.Carts.Reply.List.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts2.Ecommerce.Stores.Carts.Reply.List.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Carts.Request.Create.Id {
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

extension MailchimpContracts2.Ecommerce.Stores.Carts.Request.Create.Lines.Price {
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

extension MailchimpContracts2.Ecommerce.Stores.Carts.Request.Create.Lines {
    public enum Price: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Carts.Request.Create.OrderTotal {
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

extension MailchimpContracts2.Ecommerce.Stores.Carts.Request.Create.TaxTotal {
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

extension MailchimpContracts2.Ecommerce.Stores.Carts.Request.Create {
    public enum Id: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Carts.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Lines: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var price: MailchimpContracts2.Ecommerce.Stores.Carts.Request.Create.Lines.Price
        public var productId: String
        public var productVariantId: String
        public var quantity: Int64

        public init(id: String, price: MailchimpContracts2.Ecommerce.Stores.Carts.Request.Create.Lines.Price, productId: String, productVariantId: String, quantity: Int64) {
            self.id = id
            self.price = price
            self.productId = productId
            self.productVariantId = productVariantId
            self.quantity = quantity
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Carts.Request.Create {
    public enum OrderTotal: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Carts.Request.Create {
    public enum TaxTotal: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Carts.Request.Update.Id {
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

extension MailchimpContracts2.Ecommerce.Stores.Carts.Request.Update.Lines.Price {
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

extension MailchimpContracts2.Ecommerce.Stores.Carts.Request.Update.Lines {
    public enum Price: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Carts.Request.Update.OrderTotal {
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

extension MailchimpContracts2.Ecommerce.Stores.Carts.Request.Update.TaxTotal {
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

extension MailchimpContracts2.Ecommerce.Stores.Carts.Request.Update {
    public enum Id: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Carts.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Lines: Hashable, Sendable, JSON.Coded {
        public var price: MailchimpContracts2.Ecommerce.Stores.Carts.Request.Update.Lines.Price?
        public var productId: String?
        public var productVariantId: String?
        public var quantity: Int64?

        public init(price: MailchimpContracts2.Ecommerce.Stores.Carts.Request.Update.Lines.Price? = nil, productId: String? = nil, productVariantId: String? = nil, quantity: Int64? = nil) {
            self.price = price
            self.productId = productId
            self.productVariantId = productVariantId
            self.quantity = quantity
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Carts.Request.Update {
    public enum OrderTotal: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Carts.Request.Update {
    public enum TaxTotal: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}
