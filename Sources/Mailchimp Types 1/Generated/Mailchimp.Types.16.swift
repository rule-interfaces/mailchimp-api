public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Mailchimp_Publications

extension Mailchimp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ECommerceCustomer: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [Mailchimp.ECommerceCustomer.Links]?
        public var address: Mailchimp.ECommerceCustomer.Address?
        public var company: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var emailAddress: String?
        public var firstName: String?
        public var id: String?
        public var lastName: String?
        public var optInStatus: Bool?
        public var ordersCount: Int64?
        public var smsPhoneNumber: String?
        public var totalSpent: Mailchimp.ECommerceCustomer.TotalSpent?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            links: [Mailchimp.ECommerceCustomer.Links]? = nil,
            address: Mailchimp.ECommerceCustomer.Address? = nil,
            company: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            emailAddress: String? = nil,
            firstName: String? = nil,
            id: String? = nil,
            lastName: String? = nil,
            optInStatus: Bool? = nil,
            ordersCount: Int64? = nil,
            smsPhoneNumber: String? = nil,
            totalSpent: Mailchimp.ECommerceCustomer.TotalSpent? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.links = links
            self.address = address
            self.company = company
            self.createdAt = createdAt
            self.emailAddress = emailAddress
            self.firstName = firstName
            self.id = id
            self.lastName = lastName
            self.optInStatus = optInStatus
            self.ordersCount = ordersCount
            self.smsPhoneNumber = smsPhoneNumber
            self.totalSpent = totalSpent
            self.updatedAt = updatedAt
        }
    }
}

extension Mailchimp.ECommerceCustomer.Links.Method {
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

extension Mailchimp.ECommerceCustomer.Links {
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

extension Mailchimp.ECommerceCustomer.TotalSpent {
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

extension Mailchimp.ECommerceCustomer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: Mailchimp.ECommerceCustomer.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: Mailchimp.ECommerceCustomer.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension Mailchimp.ECommerceCustomer {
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

extension Mailchimp.ECommerceCustomer {
    public enum TotalSpent: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}
