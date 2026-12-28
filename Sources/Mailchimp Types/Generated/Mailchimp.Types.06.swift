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
    public struct ECommerceOrder: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [Mailchimp.ECommerceOrder.Links]?
        public var billingAddress: Mailchimp.ECommerceOrder.BillingAddress?
        public var campaignId: String?
        public var cartId: String?
        public var cancelledAtForeign: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var currencyCode: String?
        public var customer: Mailchimp.ECommerceCustomer?
        public var discountTotal: Double?
        public var financialStatus: String?
        public var fulfillmentStatus: String?
        public var id: String?
        public var landingSite: String?
        public var lines: [Mailchimp.ECommerceOrderLineItem]?
        public var orderTotal: Mailchimp.ECommerceOrder.OrderTotal?
        public var orderUrl: String?
        public var outreach: Mailchimp.ECommerceOrder.Outreach?
        public var processedAtForeign: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var promos: [Mailchimp.ECommerceOrder.Promos]?
        public var shippingAddress: Mailchimp.ECommerceOrder.ShippingAddress?
        public var shippingTotal: Mailchimp.ECommerceOrder.ShippingTotal?
        public var storeId: String?
        public var taxTotal: Mailchimp.ECommerceOrder.TaxTotal?
        public var trackingCarrier: String?
        public var trackingCode: String?
        public var trackingNumber: String?
        public var trackingUrl: String?
        public var updatedAtForeign: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        @inline(never)
        public init(
            links: [Mailchimp.ECommerceOrder.Links]? = nil,
            billingAddress: Mailchimp.ECommerceOrder.BillingAddress? = nil,
            campaignId: String? = nil,
            cartId: String? = nil,
            cancelledAtForeign: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            currencyCode: String? = nil,
            customer: Mailchimp.ECommerceCustomer? = nil,
            discountTotal: Double? = nil,
            financialStatus: String? = nil,
            fulfillmentStatus: String? = nil,
            id: String? = nil,
            landingSite: String? = nil,
            lines: [Mailchimp.ECommerceOrderLineItem]? = nil,
            orderTotal: Mailchimp.ECommerceOrder.OrderTotal? = nil,
            orderUrl: String? = nil,
            outreach: Mailchimp.ECommerceOrder.Outreach? = nil,
            processedAtForeign: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            promos: [Mailchimp.ECommerceOrder.Promos]? = nil,
            shippingAddress: Mailchimp.ECommerceOrder.ShippingAddress? = nil,
            shippingTotal: Mailchimp.ECommerceOrder.ShippingTotal? = nil,
            storeId: String? = nil,
            taxTotal: Mailchimp.ECommerceOrder.TaxTotal? = nil,
            trackingCarrier: String? = nil,
            trackingCode: String? = nil,
            trackingNumber: String? = nil,
            trackingUrl: String? = nil,
            updatedAtForeign: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.links = links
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
            self.storeId = storeId
            self.taxTotal = taxTotal
            self.trackingCarrier = trackingCarrier
            self.trackingCode = trackingCode
            self.trackingNumber = trackingNumber
            self.trackingUrl = trackingUrl
            self.updatedAtForeign = updatedAtForeign
        }
    }
}

extension Mailchimp.ECommerceOrder.Links.Method {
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

extension Mailchimp.ECommerceOrder.Links {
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

extension Mailchimp.ECommerceOrder.OrderTotal {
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

extension Mailchimp.ECommerceOrder.Promos.TypeValue {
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

extension Mailchimp.ECommerceOrder.Promos {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixed
        case percentage
        case other(String)
    }
}

extension Mailchimp.ECommerceOrder.ShippingTotal {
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

extension Mailchimp.ECommerceOrder.TaxTotal {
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

extension Mailchimp.ECommerceOrder {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: Mailchimp.ECommerceOrder.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: Mailchimp.ECommerceOrder.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension Mailchimp.ECommerceOrder {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingAddress: Hashable, Sendable, JSON.Coded {
        public var address1: String?
        public var address2: String?
        public var city: String?
        public var company: String?
        public var country: String?
        public var countryCode: String?
        public var latitude: Double?
        public var longitude: Double?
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
            latitude: Double? = nil,
            longitude: Double? = nil,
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

extension Mailchimp.ECommerceOrder {
    public enum OrderTotal: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension Mailchimp.ECommerceOrder {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Outreach: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var publishedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var type: String?

        public init(id: String? = nil, name: String? = nil, publishedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, type: String? = nil) {
            self.id = id
            self.name = name
            self.publishedTime = publishedTime
            self.type = type
        }
    }
}

extension Mailchimp.ECommerceOrder {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Promos: Hashable, Sendable, JSON.Coded {
        public var amountDiscounted: Double?
        public var code: String?
        public var type: Mailchimp.ECommerceOrder.Promos.TypeValue?

        public init(amountDiscounted: Double? = nil, code: String? = nil, type: Mailchimp.ECommerceOrder.Promos.TypeValue? = nil) {
            self.amountDiscounted = amountDiscounted
            self.code = code
            self.type = type
        }
    }
}

extension Mailchimp.ECommerceOrder {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShippingAddress: Hashable, Sendable, JSON.Coded {
        public var address1: String?
        public var address2: String?
        public var city: String?
        public var company: String?
        public var country: String?
        public var countryCode: String?
        public var latitude: Double?
        public var longitude: Double?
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
            latitude: Double? = nil,
            longitude: Double? = nil,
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

extension Mailchimp.ECommerceOrder {
    public enum ShippingTotal: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension Mailchimp.ECommerceOrder {
    public enum TaxTotal: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}
