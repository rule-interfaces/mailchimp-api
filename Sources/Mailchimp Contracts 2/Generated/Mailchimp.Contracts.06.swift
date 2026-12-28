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
    public struct Orders: Orders.Interface, Sendable {
        public protocol Interface {
            var lines: MailchimpContracts2.Ecommerce.Stores.Orders.Lines { get }
            func list(storeId: String, _ query: MailchimpContracts2.Ecommerce.Stores.Orders.Request.ListQuery) async throws(Mailchimp.Failure) -> MailchimpContracts2.Ecommerce.Stores.Orders.Reply.List
            func create(storeId: String, _ request: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create) async throws(Mailchimp.Failure) -> Mailchimp.ECommerceOrder
            func get(storeId: String, orderId: String, _ query: MailchimpContracts2.Ecommerce.Stores.Orders.Request.GetQuery) async throws(Mailchimp.Failure) -> Mailchimp.ECommerceOrder
            func update(storeId: String, orderId: String, _ request: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update) async throws(Mailchimp.Failure) -> Mailchimp.ECommerceOrder
            func delete(storeId: String, orderId: String) async throws(Mailchimp.Failure)
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Orders: HTTP.Interface {}

extension MailchimpContracts2.Ecommerce.Stores.Orders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/ecommerce/stores"
        \.storeId
        "orders"
        HTTP.Query.form(MailchimpContracts2.Ecommerce.Stores.Orders.Request.ListQuery.self)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Orders.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "3.0/ecommerce/stores"
        \.storeId
        "orders"
        HTTP.Body.json(MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.self)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Orders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/ecommerce/stores"
        \.storeId
        "orders"
        \.orderId
        HTTP.Query.form(MailchimpContracts2.Ecommerce.Stores.Orders.Request.GetQuery.self)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Orders.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "3.0/ecommerce/stores"
        \.storeId
        "orders"
        \.orderId
        HTTP.Body.json(MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.self)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Orders.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "3.0/ecommerce/stores"
        \.storeId
        "orders"
        \.orderId
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Orders {
    public enum Request {}
}

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: Mailchimp.Joined<String>?
        public var excludeFields: Mailchimp.Joined<String>?
        public var count: Int64?
        public var offset: Int64?
        public var customerId: String?
        public var hasOutreach: Bool?
        public var campaignId: String?
        public var outreachId: String?

        public init(
            fields: Mailchimp.Joined<String>? = nil,
            excludeFields: Mailchimp.Joined<String>? = nil,
            count: Int64? = nil,
            offset: Int64? = nil,
            customerId: String? = nil,
            hasOutreach: Bool? = nil,
            campaignId: String? = nil,
            outreachId: String? = nil
        ) {
            self.fields = fields
            self.excludeFields = excludeFields
            self.count = count
            self.offset = offset
            self.customerId = customerId
            self.hasOutreach = hasOutreach
            self.campaignId = campaignId
            self.outreachId = outreachId
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var currencyCode: String
        public var customer: Mailchimp.EcommerceStoresCartsPost
        public var id: String
        public var lines: [MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.Lines]
        public var orderTotal: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.OrderTotal
        public var billingAddress: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.BillingAddress?
        public var campaignId: String?
        public var cartId: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.CartId?
        public var cancelledAtForeign: String?
        public var discountTotal: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.DiscountTotal?
        public var financialStatus: String?
        public var fulfillmentStatus: String?
        public var landingSite: String?
        public var orderUrl: String?
        public var outreach: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.Outreach?
        public var processedAtForeign: String?
        public var promos: [MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.Promos]?
        public var shippingAddress: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.ShippingAddress?
        public var shippingTotal: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.ShippingTotal?
        public var taxTotal: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.TaxTotal?
        public var trackingCarrier: String?
        public var trackingCode: String?
        public var trackingNumber: String?
        public var trackingUrl: String?
        public var updatedAtForeign: String?

        @inline(never)
        public init(
            currencyCode: String,
            customer: Mailchimp.EcommerceStoresCartsPost,
            id: String,
            lines: [MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.Lines],
            orderTotal: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.OrderTotal,
            billingAddress: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.BillingAddress? = nil,
            campaignId: String? = nil,
            cartId: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.CartId? = nil,
            cancelledAtForeign: String? = nil,
            discountTotal: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.DiscountTotal? = nil,
            financialStatus: String? = nil,
            fulfillmentStatus: String? = nil,
            landingSite: String? = nil,
            orderUrl: String? = nil,
            outreach: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.Outreach? = nil,
            processedAtForeign: String? = nil,
            promos: [MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.Promos]? = nil,
            shippingAddress: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.ShippingAddress? = nil,
            shippingTotal: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.ShippingTotal? = nil,
            taxTotal: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.TaxTotal? = nil,
            trackingCarrier: String? = nil,
            trackingCode: String? = nil,
            trackingNumber: String? = nil,
            trackingUrl: String? = nil,
            updatedAtForeign: String? = nil
        ) {
            self.currencyCode = currencyCode
            self.customer = customer
            self.id = id
            self.lines = lines
            self.orderTotal = orderTotal
            self.billingAddress = billingAddress
            self.campaignId = campaignId
            self.cartId = cartId
            self.cancelledAtForeign = cancelledAtForeign
            self.discountTotal = discountTotal
            self.financialStatus = financialStatus
            self.fulfillmentStatus = fulfillmentStatus
            self.landingSite = landingSite
            self.orderUrl = orderUrl
            self.outreach = outreach
            self.processedAtForeign = processedAtForeign
            self.promos = promos
            self.shippingAddress = shippingAddress
            self.shippingTotal = shippingTotal
            self.taxTotal = taxTotal
            self.trackingCarrier = trackingCarrier
            self.trackingCode = trackingCode
            self.trackingNumber = trackingNumber
            self.trackingUrl = trackingUrl
            self.updatedAtForeign = updatedAtForeign
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request {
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

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var billingAddress: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.BillingAddress?
        public var campaignId: String?
        public var cartId: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.CartId?
        public var cancelledAtForeign: String?
        public var currencyCode: String?
        public var customer: Mailchimp.EcommerceStoresCartsPatch?
        public var discountTotal: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.DiscountTotal?
        public var financialStatus: String?
        public var fulfillmentStatus: String?
        public var id: String?
        public var landingSite: String?
        public var lines: [MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.Lines]?
        public var orderTotal: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.OrderTotal?
        public var orderUrl: String?
        public var outreach: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.Outreach?
        public var processedAtForeign: String?
        public var promos: [MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.Promos]?
        public var shippingAddress: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.ShippingAddress?
        public var shippingTotal: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.ShippingTotal?
        public var taxTotal: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.TaxTotal?
        public var trackingCarrier: String?
        public var trackingCode: String?
        public var trackingNumber: String?
        public var trackingUrl: String?
        public var updatedAtForeign: String?

        @inline(never)
        public init(
            billingAddress: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.BillingAddress? = nil,
            campaignId: String? = nil,
            cartId: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.CartId? = nil,
            cancelledAtForeign: String? = nil,
            currencyCode: String? = nil,
            customer: Mailchimp.EcommerceStoresCartsPatch? = nil,
            discountTotal: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.DiscountTotal? = nil,
            financialStatus: String? = nil,
            fulfillmentStatus: String? = nil,
            id: String? = nil,
            landingSite: String? = nil,
            lines: [MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.Lines]? = nil,
            orderTotal: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.OrderTotal? = nil,
            orderUrl: String? = nil,
            outreach: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.Outreach? = nil,
            processedAtForeign: String? = nil,
            promos: [MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.Promos]? = nil,
            shippingAddress: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.ShippingAddress? = nil,
            shippingTotal: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.ShippingTotal? = nil,
            taxTotal: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.TaxTotal? = nil,
            trackingCarrier: String? = nil,
            trackingCode: String? = nil,
            trackingNumber: String? = nil,
            trackingUrl: String? = nil,
            updatedAtForeign: String? = nil
        ) {
            self.billingAddress = billingAddress
            self.campaignId = campaignId
            self.cartId = cartId
            self.cancelledAtForeign = cancelledAtForeign
            self.currencyCode = currencyCode
            self.customer = customer
            self.discountTotal = discountTotal
            self.financialStatus = financialStatus
            self.fulfillmentStatus = fulfillmentStatus
            self.id = id
            self.landingSite = landingSite
            self.lines = lines
            self.orderTotal = orderTotal
            self.orderUrl = orderUrl
            self.outreach = outreach
            self.processedAtForeign = processedAtForeign
            self.promos = promos
            self.shippingAddress = shippingAddress
            self.shippingTotal = shippingTotal
            self.taxTotal = taxTotal
            self.trackingCarrier = trackingCarrier
            self.trackingCode = trackingCode
            self.trackingNumber = trackingNumber
            self.trackingUrl = trackingUrl
            self.updatedAtForeign = updatedAtForeign
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Orders {
    public enum Reply {}
}

extension MailchimpContracts2.Ecommerce.Stores.Orders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts2.Ecommerce.Stores.Orders.Reply.List.Links]?
        public var orders: [Mailchimp.ECommerceOrder]?
        public var storeId: String?
        public var totalItems: Int64?

        public init(links: [MailchimpContracts2.Ecommerce.Stores.Orders.Reply.List.Links]? = nil, orders: [Mailchimp.ECommerceOrder]? = nil, storeId: String? = nil, totalItems: Int64? = nil) {
            self.links = links
            self.orders = orders
            self.storeId = storeId
            self.totalItems = totalItems
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Orders.Reply.List.Links.Method {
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

extension MailchimpContracts2.Ecommerce.Stores.Orders.Reply.List.Links {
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

extension MailchimpContracts2.Ecommerce.Stores.Orders.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts2.Ecommerce.Stores.Orders.Reply.List.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts2.Ecommerce.Stores.Orders.Reply.List.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.BillingAddress.Latitude {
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

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.BillingAddress.Longitude {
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

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.BillingAddress {
    public enum Latitude: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.BillingAddress {
    public enum Longitude: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.CartId {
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

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.DiscountTotal {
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

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.Lines.Discount {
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

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.Lines.Price {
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

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.Lines {
    public enum Discount: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.Lines {
    public enum Price: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.OrderTotal {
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

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.Promos.AmountDiscounted {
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

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.Promos.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fixed": .fixed
            case "percentage": .percentage
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fixed: "fixed"
        case .percentage: "percentage"
        case .other(let value): value
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.Promos {
    public enum AmountDiscounted: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.Promos {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixed
        case percentage
        case other(String)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.ShippingAddress.Latitude {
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

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.ShippingAddress.Longitude {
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

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.ShippingAddress {
    public enum Latitude: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.ShippingAddress {
    public enum Longitude: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.ShippingTotal {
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

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.TaxTotal {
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

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingAddress: Hashable, Sendable, JSON.Coded {
        public var address1: String?
        public var address2: String?
        public var city: String?
        public var company: String?
        public var country: String?
        public var countryCode: String?
        public var latitude: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.BillingAddress.Latitude?
        public var longitude: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.BillingAddress.Longitude?
        public var name: String?
        public var phone: String?
        public var postalCode: String?
        public var province: String?
        public var provinceCode: String?

        public init(
            address1: String? = nil,
            address2: String? = nil,
            city: String? = nil,
            company: String? = nil,
            country: String? = nil,
            countryCode: String? = nil,
            latitude: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.BillingAddress.Latitude? = nil,
            longitude: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.BillingAddress.Longitude? = nil,
            name: String? = nil,
            phone: String? = nil,
            postalCode: String? = nil,
            province: String? = nil,
            provinceCode: String? = nil
        ) {
            self.address1 = address1
            self.address2 = address2
            self.city = city
            self.company = company
            self.country = country
            self.countryCode = countryCode
            self.latitude = latitude
            self.longitude = longitude
            self.name = name
            self.phone = phone
            self.postalCode = postalCode
            self.province = province
            self.provinceCode = provinceCode
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create {
    public enum CartId: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create {
    public enum DiscountTotal: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Lines: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var price: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.Lines.Price
        public var productId: String
        public var productVariantId: String
        public var quantity: Int64
        public var discount: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.Lines.Discount?
        public var product: Mailchimp.EcommerceStoresOrdersPost?

        public init(
            id: String,
            price: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.Lines.Price,
            productId: String,
            productVariantId: String,
            quantity: Int64,
            discount: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.Lines.Discount? = nil,
            product: Mailchimp.EcommerceStoresOrdersPost? = nil
        ) {
            self.id = id
            self.price = price
            self.productId = productId
            self.productVariantId = productVariantId
            self.quantity = quantity
            self.discount = discount
            self.product = product
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create {
    public enum OrderTotal: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Outreach: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Promos: Hashable, Sendable, JSON.Coded {
        public var amountDiscounted: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.Promos.AmountDiscounted
        public var code: String
        public var type: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.Promos.TypeValue

        public init(
            amountDiscounted: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.Promos.AmountDiscounted,
            code: String,
            type: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.Promos.TypeValue
        ) {
            self.amountDiscounted = amountDiscounted
            self.code = code
            self.type = type
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShippingAddress: Hashable, Sendable, JSON.Coded {
        public var address1: String?
        public var address2: String?
        public var city: String?
        public var company: String?
        public var country: String?
        public var countryCode: String?
        public var latitude: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.ShippingAddress.Latitude?
        public var longitude: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.ShippingAddress.Longitude?
        public var name: String?
        public var phone: String?
        public var postalCode: String?
        public var province: String?
        public var provinceCode: String?

        public init(
            address1: String? = nil,
            address2: String? = nil,
            city: String? = nil,
            company: String? = nil,
            country: String? = nil,
            countryCode: String? = nil,
            latitude: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.ShippingAddress.Latitude? = nil,
            longitude: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.ShippingAddress.Longitude? = nil,
            name: String? = nil,
            phone: String? = nil,
            postalCode: String? = nil,
            province: String? = nil,
            provinceCode: String? = nil
        ) {
            self.address1 = address1
            self.address2 = address2
            self.city = city
            self.company = company
            self.country = country
            self.countryCode = countryCode
            self.latitude = latitude
            self.longitude = longitude
            self.name = name
            self.phone = phone
            self.postalCode = postalCode
            self.province = province
            self.provinceCode = provinceCode
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create {
    public enum ShippingTotal: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create {
    public enum TaxTotal: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.BillingAddress.Latitude {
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

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.BillingAddress.Longitude {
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

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.BillingAddress {
    public enum Latitude: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.BillingAddress {
    public enum Longitude: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.CartId {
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

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.DiscountTotal {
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

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.Lines.Discount {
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

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.Lines.Price {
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

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.Lines {
    public enum Discount: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.Lines {
    public enum Price: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.OrderTotal {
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

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.Promos.AmountDiscounted {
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

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.Promos.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fixed": .fixed
            case "percentage": .percentage
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fixed: "fixed"
        case .percentage: "percentage"
        case .other(let value): value
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.Promos {
    public enum AmountDiscounted: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.Promos {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixed
        case percentage
        case other(String)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.ShippingAddress.Latitude {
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

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.ShippingAddress.Longitude {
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

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.ShippingAddress {
    public enum Latitude: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.ShippingAddress {
    public enum Longitude: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.ShippingTotal {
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

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.TaxTotal {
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

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingAddress: Hashable, Sendable, JSON.Coded {
        public var address1: String?
        public var address2: String?
        public var city: String?
        public var company: String?
        public var country: String?
        public var countryCode: String?
        public var latitude: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.BillingAddress.Latitude?
        public var longitude: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.BillingAddress.Longitude?
        public var name: String?
        public var phone: String?
        public var postalCode: String?
        public var province: String?
        public var provinceCode: String?

        public init(
            address1: String? = nil,
            address2: String? = nil,
            city: String? = nil,
            company: String? = nil,
            country: String? = nil,
            countryCode: String? = nil,
            latitude: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.BillingAddress.Latitude? = nil,
            longitude: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.BillingAddress.Longitude? = nil,
            name: String? = nil,
            phone: String? = nil,
            postalCode: String? = nil,
            province: String? = nil,
            provinceCode: String? = nil
        ) {
            self.address1 = address1
            self.address2 = address2
            self.city = city
            self.company = company
            self.country = country
            self.countryCode = countryCode
            self.latitude = latitude
            self.longitude = longitude
            self.name = name
            self.phone = phone
            self.postalCode = postalCode
            self.province = province
            self.provinceCode = provinceCode
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update {
    public enum CartId: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update {
    public enum DiscountTotal: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Lines: Hashable, Sendable, JSON.Coded {
        public var discount: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.Lines.Discount?
        public var id: String?
        public var price: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.Lines.Price?
        public var productId: String?
        public var productVariantId: String?
        public var quantity: Int64?

        public init(
            discount: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.Lines.Discount? = nil,
            id: String? = nil,
            price: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.Lines.Price? = nil,
            productId: String? = nil,
            productVariantId: String? = nil,
            quantity: Int64? = nil
        ) {
            self.discount = discount
            self.id = id
            self.price = price
            self.productId = productId
            self.productVariantId = productVariantId
            self.quantity = quantity
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update {
    public enum OrderTotal: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Outreach: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Promos: Hashable, Sendable, JSON.Coded {
        public var amountDiscounted: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.Promos.AmountDiscounted
        public var code: String
        public var type: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.Promos.TypeValue

        public init(
            amountDiscounted: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.Promos.AmountDiscounted,
            code: String,
            type: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.Promos.TypeValue
        ) {
            self.amountDiscounted = amountDiscounted
            self.code = code
            self.type = type
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShippingAddress: Hashable, Sendable, JSON.Coded {
        public var address1: String?
        public var address2: String?
        public var city: String?
        public var company: String?
        public var country: String?
        public var countryCode: String?
        public var latitude: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.ShippingAddress.Latitude?
        public var longitude: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.ShippingAddress.Longitude?
        public var name: String?
        public var phone: String?
        public var postalCode: String?
        public var province: String?
        public var provinceCode: String?

        public init(
            address1: String? = nil,
            address2: String? = nil,
            city: String? = nil,
            company: String? = nil,
            country: String? = nil,
            countryCode: String? = nil,
            latitude: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.ShippingAddress.Latitude? = nil,
            longitude: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.ShippingAddress.Longitude? = nil,
            name: String? = nil,
            phone: String? = nil,
            postalCode: String? = nil,
            province: String? = nil,
            provinceCode: String? = nil
        ) {
            self.address1 = address1
            self.address2 = address2
            self.city = city
            self.company = company
            self.country = country
            self.countryCode = countryCode
            self.latitude = latitude
            self.longitude = longitude
            self.name = name
            self.phone = phone
            self.postalCode = postalCode
            self.province = province
            self.provinceCode = provinceCode
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update {
    public enum ShippingTotal: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update {
    public enum TaxTotal: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}
