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

extension MailchimpContracts2.Ecommerce {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stores: Stores.Interface, Sendable {
        public protocol Interface {
            var carts: MailchimpContracts2.Ecommerce.Stores.Carts { get }
            var customers: MailchimpContracts2.Ecommerce.Stores.Customers { get }
            var orders: MailchimpContracts2.Ecommerce.Stores.Orders { get }
            var products: MailchimpContracts2.Ecommerce.Stores.Products { get }
            var promoRules: MailchimpContracts2.Ecommerce.Stores.PromoRules { get }
            func list(_ query: MailchimpContracts2.Ecommerce.Stores.Request.ListQuery) async throws(Mailchimp.Failure) -> MailchimpContracts2.Ecommerce.Stores.Reply.List
            func create(_ request: MailchimpContracts2.Ecommerce.Stores.Request.Create) async throws(Mailchimp.Failure) -> Mailchimp.ECommerceStore
            func get(storeId: String, _ query: MailchimpContracts2.Ecommerce.Stores.Request.GetQuery) async throws(Mailchimp.Failure) -> Mailchimp.ECommerceStore
            func update(storeId: String, _ request: MailchimpContracts2.Ecommerce.Stores.Request.Update) async throws(Mailchimp.Failure) -> Mailchimp.ECommerceStore
            func delete(storeId: String) async throws(Mailchimp.Failure)
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores: HTTP.Interface {}

extension MailchimpContracts2.Ecommerce.Stores.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/ecommerce/stores"
        HTTP.Query.form(MailchimpContracts2.Ecommerce.Stores.Request.ListQuery.self)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "3.0/ecommerce/stores"
        HTTP.Body.json(MailchimpContracts2.Ecommerce.Stores.Request.Create.self)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/ecommerce/stores"
        \.storeId
        HTTP.Query.form(MailchimpContracts2.Ecommerce.Stores.Request.GetQuery.self)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "3.0/ecommerce/stores"
        \.storeId
        HTTP.Body.json(MailchimpContracts2.Ecommerce.Stores.Request.Update.self)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "3.0/ecommerce/stores"
        \.storeId
    }
}

extension MailchimpContracts2.Ecommerce.Stores {
    public enum Request {}
}

extension MailchimpContracts2.Ecommerce.Stores.Request {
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

extension MailchimpContracts2.Ecommerce.Stores.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var currencyCode: String
        public var id: String
        public var listId: String
        public var name: String
        public var address: MailchimpContracts2.Ecommerce.Stores.Request.Create.Address?
        public var domain: String?
        public var emailAddress: String?
        public var isSyncing: Bool?
        public var moneyFormat: String?
        public var phone: String?
        public var platform: String?
        public var primaryLocale: String?
        public var timezone: String?

        public init(
            currencyCode: String,
            id: String,
            listId: String,
            name: String,
            address: MailchimpContracts2.Ecommerce.Stores.Request.Create.Address? = nil,
            domain: String? = nil,
            emailAddress: String? = nil,
            isSyncing: Bool? = nil,
            moneyFormat: String? = nil,
            phone: String? = nil,
            platform: String? = nil,
            primaryLocale: String? = nil,
            timezone: String? = nil
        ) {
            self.currencyCode = currencyCode
            self.id = id
            self.listId = listId
            self.name = name
            self.address = address
            self.domain = domain
            self.emailAddress = emailAddress
            self.isSyncing = isSyncing
            self.moneyFormat = moneyFormat
            self.phone = phone
            self.platform = platform
            self.primaryLocale = primaryLocale
            self.timezone = timezone
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Request {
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

extension MailchimpContracts2.Ecommerce.Stores.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var address: MailchimpContracts2.Ecommerce.Stores.Request.Update.Address?
        public var currencyCode: String?
        public var domain: String?
        public var emailAddress: String?
        public var isSyncing: Bool?
        public var moneyFormat: String?
        public var name: String?
        public var phone: String?
        public var platform: String?
        public var primaryLocale: String?
        public var timezone: String?

        public init(
            address: MailchimpContracts2.Ecommerce.Stores.Request.Update.Address? = nil,
            currencyCode: String? = nil,
            domain: String? = nil,
            emailAddress: String? = nil,
            isSyncing: Bool? = nil,
            moneyFormat: String? = nil,
            name: String? = nil,
            phone: String? = nil,
            platform: String? = nil,
            primaryLocale: String? = nil,
            timezone: String? = nil
        ) {
            self.address = address
            self.currencyCode = currencyCode
            self.domain = domain
            self.emailAddress = emailAddress
            self.isSyncing = isSyncing
            self.moneyFormat = moneyFormat
            self.name = name
            self.phone = phone
            self.platform = platform
            self.primaryLocale = primaryLocale
            self.timezone = timezone
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores {
    public enum Reply {}
}

extension MailchimpContracts2.Ecommerce.Stores.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts2.Ecommerce.Stores.Reply.List.Links]?
        public var stores: [Mailchimp.ECommerceStore]?
        public var totalItems: Int64?

        public init(links: [MailchimpContracts2.Ecommerce.Stores.Reply.List.Links]? = nil, stores: [Mailchimp.ECommerceStore]? = nil, totalItems: Int64? = nil) {
            self.links = links
            self.stores = stores
            self.totalItems = totalItems
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Reply.List.Links.Method {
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

extension MailchimpContracts2.Ecommerce.Stores.Reply.List.Links {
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

extension MailchimpContracts2.Ecommerce.Stores.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts2.Ecommerce.Stores.Reply.List.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts2.Ecommerce.Stores.Reply.List.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Request.Create.Address.Latitude {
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

extension MailchimpContracts2.Ecommerce.Stores.Request.Create.Address.Longitude {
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

extension MailchimpContracts2.Ecommerce.Stores.Request.Create.Address {
    public enum Latitude: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Request.Create.Address {
    public enum Longitude: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Address: Hashable, Sendable, JSON.Coded {
        public var address1: String?
        public var address2: String?
        public var city: String?
        public var country: String?
        public var countryCode: String?
        public var latitude: MailchimpContracts2.Ecommerce.Stores.Request.Create.Address.Latitude?
        public var longitude: MailchimpContracts2.Ecommerce.Stores.Request.Create.Address.Longitude?
        public var postalCode: String?
        public var province: String?
        public var provinceCode: String?

        public init(
            address1: String? = nil,
            address2: String? = nil,
            city: String? = nil,
            country: String? = nil,
            countryCode: String? = nil,
            latitude: MailchimpContracts2.Ecommerce.Stores.Request.Create.Address.Latitude? = nil,
            longitude: MailchimpContracts2.Ecommerce.Stores.Request.Create.Address.Longitude? = nil,
            postalCode: String? = nil,
            province: String? = nil,
            provinceCode: String? = nil
        ) {
            self.address1 = address1
            self.address2 = address2
            self.city = city
            self.country = country
            self.countryCode = countryCode
            self.latitude = latitude
            self.longitude = longitude
            self.postalCode = postalCode
            self.province = province
            self.provinceCode = provinceCode
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Request.Update.Address.Latitude {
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

extension MailchimpContracts2.Ecommerce.Stores.Request.Update.Address.Longitude {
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

extension MailchimpContracts2.Ecommerce.Stores.Request.Update.Address {
    public enum Latitude: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Request.Update.Address {
    public enum Longitude: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Address: Hashable, Sendable, JSON.Coded {
        public var address1: String?
        public var address2: String?
        public var city: String?
        public var country: String?
        public var countryCode: String?
        public var latitude: MailchimpContracts2.Ecommerce.Stores.Request.Update.Address.Latitude?
        public var longitude: MailchimpContracts2.Ecommerce.Stores.Request.Update.Address.Longitude?
        public var postalCode: String?
        public var province: String?
        public var provinceCode: String?

        public init(
            address1: String? = nil,
            address2: String? = nil,
            city: String? = nil,
            country: String? = nil,
            countryCode: String? = nil,
            latitude: MailchimpContracts2.Ecommerce.Stores.Request.Update.Address.Latitude? = nil,
            longitude: MailchimpContracts2.Ecommerce.Stores.Request.Update.Address.Longitude? = nil,
            postalCode: String? = nil,
            province: String? = nil,
            provinceCode: String? = nil
        ) {
            self.address1 = address1
            self.address2 = address2
            self.city = city
            self.country = country
            self.countryCode = countryCode
            self.latitude = latitude
            self.longitude = longitude
            self.postalCode = postalCode
            self.province = province
            self.provinceCode = provinceCode
        }
    }
}
