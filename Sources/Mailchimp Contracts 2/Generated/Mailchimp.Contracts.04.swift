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
    public struct Customers: Customers.Interface, Sendable {
        public protocol Interface {
            func list(
                storeId: String,
                _ query: MailchimpContracts2.Ecommerce.Stores.Customers.Request.ListQuery
            ) async throws(Mailchimp.Failure) -> MailchimpContracts2.Ecommerce.Stores.Customers.Reply.List
            func create(storeId: String, _ request: MailchimpContracts2.Ecommerce.Stores.Customers.Request.Create) async throws(Mailchimp.Failure) -> Mailchimp.ECommerceCustomer
            func get(storeId: String, customerId: String, _ query: MailchimpContracts2.Ecommerce.Stores.Customers.Request.GetQuery) async throws(Mailchimp.Failure) -> Mailchimp.ECommerceCustomer
            func upsert(storeId: String, customerId: String, _ request: MailchimpContracts2.Ecommerce.Stores.Customers.Request.Upsert) async throws(Mailchimp.Failure) -> Mailchimp.ECommerceCustomer
            func update(storeId: String, customerId: String, _ request: MailchimpContracts2.Ecommerce.Stores.Customers.Request.Update) async throws(Mailchimp.Failure) -> Mailchimp.ECommerceCustomer
            func delete(storeId: String, customerId: String) async throws(Mailchimp.Failure)
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Customers: HTTP.Interface {}

extension MailchimpContracts2.Ecommerce.Stores.Customers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/ecommerce/stores"
        \.storeId
        "customers"
        HTTP.Query.form(MailchimpContracts2.Ecommerce.Stores.Customers.Request.ListQuery.self)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Customers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "3.0/ecommerce/stores"
        \.storeId
        "customers"
        HTTP.Body.json(MailchimpContracts2.Ecommerce.Stores.Customers.Request.Create.self)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Customers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/ecommerce/stores"
        \.storeId
        "customers"
        \.customerId
        HTTP.Query.form(MailchimpContracts2.Ecommerce.Stores.Customers.Request.GetQuery.self)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Customers.Upsert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "3.0/ecommerce/stores"
        \.storeId
        "customers"
        \.customerId
        HTTP.Body.json(MailchimpContracts2.Ecommerce.Stores.Customers.Request.Upsert.self)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Customers.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "3.0/ecommerce/stores"
        \.storeId
        "customers"
        \.customerId
        HTTP.Body.json(MailchimpContracts2.Ecommerce.Stores.Customers.Request.Update.self)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Customers.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "3.0/ecommerce/stores"
        \.storeId
        "customers"
        \.customerId
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Customers {
    public enum Request {}
}

extension MailchimpContracts2.Ecommerce.Stores.Customers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: Mailchimp.Joined<String>?
        public var excludeFields: Mailchimp.Joined<String>?
        public var count: Int64?
        public var offset: Int64?
        public var emailAddress: String?

        public init(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil, count: Int64? = nil, offset: Int64? = nil, emailAddress: String? = nil) {
            self.fields = fields
            self.excludeFields = excludeFields
            self.count = count
            self.offset = offset
            self.emailAddress = emailAddress
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Customers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var optInStatus: Bool
        public var address: MailchimpContracts2.Ecommerce.Stores.Customers.Request.Create.Address?
        public var company: String?
        public var emailAddress: String?
        public var firstName: String?
        public var lastName: String?
        public var smsPhoneNumber: String?
        public var totalSpent: MailchimpContracts2.Ecommerce.Stores.Customers.Request.Create.TotalSpent?

        public init(
            id: String,
            optInStatus: Bool,
            address: MailchimpContracts2.Ecommerce.Stores.Customers.Request.Create.Address? = nil,
            company: String? = nil,
            emailAddress: String? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            smsPhoneNumber: String? = nil,
            totalSpent: MailchimpContracts2.Ecommerce.Stores.Customers.Request.Create.TotalSpent? = nil
        ) {
            self.id = id
            self.optInStatus = optInStatus
            self.address = address
            self.company = company
            self.emailAddress = emailAddress
            self.firstName = firstName
            self.lastName = lastName
            self.smsPhoneNumber = smsPhoneNumber
            self.totalSpent = totalSpent
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Customers.Request {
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

extension MailchimpContracts2.Ecommerce.Stores.Customers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upsert: Hashable, Sendable, JSON.Coded {
        public var address: MailchimpContracts2.Ecommerce.Stores.Customers.Request.Upsert.Address?
        public var company: String?
        public var emailAddress: String?
        public var firstName: String?
        public var id: String?
        public var lastName: String?
        public var optInStatus: Bool?
        public var smsPhoneNumber: String?
        public var totalSpent: MailchimpContracts2.Ecommerce.Stores.Customers.Request.Upsert.TotalSpent?

        public init(
            address: MailchimpContracts2.Ecommerce.Stores.Customers.Request.Upsert.Address? = nil,
            company: String? = nil,
            emailAddress: String? = nil,
            firstName: String? = nil,
            id: String? = nil,
            lastName: String? = nil,
            optInStatus: Bool? = nil,
            smsPhoneNumber: String? = nil,
            totalSpent: MailchimpContracts2.Ecommerce.Stores.Customers.Request.Upsert.TotalSpent? = nil
        ) {
            self.address = address
            self.company = company
            self.emailAddress = emailAddress
            self.firstName = firstName
            self.id = id
            self.lastName = lastName
            self.optInStatus = optInStatus
            self.smsPhoneNumber = smsPhoneNumber
            self.totalSpent = totalSpent
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Customers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var address: MailchimpContracts2.Ecommerce.Stores.Customers.Request.Update.Address?
        public var company: String?
        public var firstName: String?
        public var lastName: String?
        public var optInStatus: Bool?
        public var totalSpent: MailchimpContracts2.Ecommerce.Stores.Customers.Request.Update.TotalSpent?

        public init(
            id: String? = nil,
            address: MailchimpContracts2.Ecommerce.Stores.Customers.Request.Update.Address? = nil,
            company: String? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            optInStatus: Bool? = nil,
            totalSpent: MailchimpContracts2.Ecommerce.Stores.Customers.Request.Update.TotalSpent? = nil
        ) {
            self.id = id
            self.address = address
            self.company = company
            self.firstName = firstName
            self.lastName = lastName
            self.optInStatus = optInStatus
            self.totalSpent = totalSpent
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Customers {
    public enum Reply {}
}

extension MailchimpContracts2.Ecommerce.Stores.Customers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts2.Ecommerce.Stores.Customers.Reply.List.Links]?
        public var customers: [Mailchimp.ECommerceCustomer]?
        public var storeId: String?
        public var totalItems: Int64?

        public init(
            links: [MailchimpContracts2.Ecommerce.Stores.Customers.Reply.List.Links]? = nil,
            customers: [Mailchimp.ECommerceCustomer]? = nil,
            storeId: String? = nil,
            totalItems: Int64? = nil
        ) {
            self.links = links
            self.customers = customers
            self.storeId = storeId
            self.totalItems = totalItems
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Customers.Reply.List.Links.Method {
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

extension MailchimpContracts2.Ecommerce.Stores.Customers.Reply.List.Links {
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

extension MailchimpContracts2.Ecommerce.Stores.Customers.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts2.Ecommerce.Stores.Customers.Reply.List.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(
            href: String? = nil,
            method: MailchimpContracts2.Ecommerce.Stores.Customers.Reply.List.Links.Method? = nil,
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

extension MailchimpContracts2.Ecommerce.Stores.Customers.Request.Create.TotalSpent {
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

extension MailchimpContracts2.Ecommerce.Stores.Customers.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Address: Hashable, Sendable, JSON.Coded {
        public var address1: String?
        public var address2: String?
        public var city: String?
        public var country: String?
        public var countryCode: String?
        public var postalCode: String?
        public var province: String?
        public var provinceCode: String?

        public init(
            address1: String? = nil,
            address2: String? = nil,
            city: String? = nil,
            country: String? = nil,
            countryCode: String? = nil,
            postalCode: String? = nil,
            province: String? = nil,
            provinceCode: String? = nil
        ) {
            self.address1 = address1
            self.address2 = address2
            self.city = city
            self.country = country
            self.countryCode = countryCode
            self.postalCode = postalCode
            self.province = province
            self.provinceCode = provinceCode
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Customers.Request.Create {
    public enum TotalSpent: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Customers.Request.Upsert.TotalSpent {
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

extension MailchimpContracts2.Ecommerce.Stores.Customers.Request.Upsert {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Address: Hashable, Sendable, JSON.Coded {
        public var address1: String?
        public var address2: String?
        public var city: String?
        public var country: String?
        public var countryCode: String?
        public var postalCode: String?
        public var province: String?
        public var provinceCode: String?

        public init(
            address1: String? = nil,
            address2: String? = nil,
            city: String? = nil,
            country: String? = nil,
            countryCode: String? = nil,
            postalCode: String? = nil,
            province: String? = nil,
            provinceCode: String? = nil
        ) {
            self.address1 = address1
            self.address2 = address2
            self.city = city
            self.country = country
            self.countryCode = countryCode
            self.postalCode = postalCode
            self.province = province
            self.provinceCode = provinceCode
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Customers.Request.Upsert {
    public enum TotalSpent: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Customers.Request.Update.TotalSpent {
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

extension MailchimpContracts2.Ecommerce.Stores.Customers.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Address: Hashable, Sendable, JSON.Coded {
        public var address1: String?
        public var address2: String?
        public var city: String?
        public var country: String?
        public var countryCode: String?
        public var postalCode: String?
        public var province: String?
        public var provinceCode: String?

        public init(
            address1: String? = nil,
            address2: String? = nil,
            city: String? = nil,
            country: String? = nil,
            countryCode: String? = nil,
            postalCode: String? = nil,
            province: String? = nil,
            provinceCode: String? = nil
        ) {
            self.address1 = address1
            self.address2 = address2
            self.city = city
            self.country = country
            self.countryCode = countryCode
            self.postalCode = postalCode
            self.province = province
            self.provinceCode = provinceCode
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Customers.Request.Update {
    public enum TotalSpent: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}
