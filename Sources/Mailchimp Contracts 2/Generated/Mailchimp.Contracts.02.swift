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

extension MailchimpContracts2.Ecommerce.Stores.Carts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lines: Lines.Interface, Sendable {
        public protocol Interface {
            func list(
                storeId: String,
                cartId: String,
                _ query: MailchimpContracts2.Ecommerce.Stores.Carts.Lines.Request.ListQuery
            ) async throws(Mailchimp.Failure) -> MailchimpContracts2.Ecommerce.Stores.Carts.Lines.Reply.List
            func create(storeId: String, cartId: String, _ request: MailchimpContracts2.Ecommerce.Stores.Carts.Lines.Request.Create) async throws(Mailchimp.Failure) -> Mailchimp.ECommerceCartLineItem
            func get(
                storeId: String,
                cartId: String,
                lineId: String,
                _ query: MailchimpContracts2.Ecommerce.Stores.Carts.Lines.Request.GetQuery
            ) async throws(Mailchimp.Failure) -> Mailchimp.ECommerceCartLineItem
            func update(
                storeId: String,
                cartId: String,
                lineId: String,
                _ request: MailchimpContracts2.Ecommerce.Stores.Carts.Lines.Request.Update
            ) async throws(Mailchimp.Failure) -> Mailchimp.ECommerceCartLineItem
            func delete(storeId: String, cartId: String, lineId: String) async throws(Mailchimp.Failure)
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Carts.Lines: HTTP.Interface {}

extension MailchimpContracts2.Ecommerce.Stores.Carts.Lines.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/ecommerce/stores"
        \.storeId
        "carts"
        \.cartId
        "lines"
        HTTP.Query.form(MailchimpContracts2.Ecommerce.Stores.Carts.Lines.Request.ListQuery.self)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Carts.Lines.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "3.0/ecommerce/stores"
        \.storeId
        "carts"
        \.cartId
        "lines"
        HTTP.Body.json(MailchimpContracts2.Ecommerce.Stores.Carts.Lines.Request.Create.self)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Carts.Lines.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/ecommerce/stores"
        \.storeId
        "carts"
        \.cartId
        "lines"
        \.lineId
        HTTP.Query.form(MailchimpContracts2.Ecommerce.Stores.Carts.Lines.Request.GetQuery.self)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Carts.Lines.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "3.0/ecommerce/stores"
        \.storeId
        "carts"
        \.cartId
        "lines"
        \.lineId
        HTTP.Body.json(MailchimpContracts2.Ecommerce.Stores.Carts.Lines.Request.Update.self)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Carts.Lines.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "3.0/ecommerce/stores"
        \.storeId
        "carts"
        \.cartId
        "lines"
        \.lineId
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Carts.Lines {
    public enum Request {}
}

extension MailchimpContracts2.Ecommerce.Stores.Carts.Lines.Request {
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

extension MailchimpContracts2.Ecommerce.Stores.Carts.Lines.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var price: MailchimpContracts2.Ecommerce.Stores.Carts.Lines.Request.Create.Price
        public var productId: String
        public var productVariantId: String
        public var quantity: Int64

        public init(id: String, price: MailchimpContracts2.Ecommerce.Stores.Carts.Lines.Request.Create.Price, productId: String, productVariantId: String, quantity: Int64) {
            self.id = id
            self.price = price
            self.productId = productId
            self.productVariantId = productVariantId
            self.quantity = quantity
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Carts.Lines.Request {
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

extension MailchimpContracts2.Ecommerce.Stores.Carts.Lines.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var price: MailchimpContracts2.Ecommerce.Stores.Carts.Lines.Request.Update.Price?
        public var productId: String?
        public var productVariantId: String?
        public var quantity: Int64?

        public init(price: MailchimpContracts2.Ecommerce.Stores.Carts.Lines.Request.Update.Price? = nil, productId: String? = nil, productVariantId: String? = nil, quantity: Int64? = nil) {
            self.price = price
            self.productId = productId
            self.productVariantId = productVariantId
            self.quantity = quantity
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Carts.Lines {
    public enum Reply {}
}

extension MailchimpContracts2.Ecommerce.Stores.Carts.Lines.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts2.Ecommerce.Stores.Carts.Lines.Reply.List.Links]?
        public var cartId: String?
        public var lines: [Mailchimp.ECommerceCartLineItem]?
        public var storeId: String?
        public var totalItems: Int64?

        public init(
            links: [MailchimpContracts2.Ecommerce.Stores.Carts.Lines.Reply.List.Links]? = nil,
            cartId: String? = nil,
            lines: [Mailchimp.ECommerceCartLineItem]? = nil,
            storeId: String? = nil,
            totalItems: Int64? = nil
        ) {
            self.links = links
            self.cartId = cartId
            self.lines = lines
            self.storeId = storeId
            self.totalItems = totalItems
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Carts.Lines.Reply.List.Links.Method {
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

extension MailchimpContracts2.Ecommerce.Stores.Carts.Lines.Reply.List.Links {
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

extension MailchimpContracts2.Ecommerce.Stores.Carts.Lines.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts2.Ecommerce.Stores.Carts.Lines.Reply.List.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(
            href: String? = nil,
            method: MailchimpContracts2.Ecommerce.Stores.Carts.Lines.Reply.List.Links.Method? = nil,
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

extension MailchimpContracts2.Ecommerce.Stores.Carts.Lines.Request.Create.Price {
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

extension MailchimpContracts2.Ecommerce.Stores.Carts.Lines.Request.Create {
    public enum Price: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Carts.Lines.Request.Update.Price {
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

extension MailchimpContracts2.Ecommerce.Stores.Carts.Lines.Request.Update {
    public enum Price: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}
