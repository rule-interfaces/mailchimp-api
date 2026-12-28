public import JSON
public import JSON_Macros
public import Mailchimp_Publications

extension Mailchimp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EcommerceStoresCartsPatch: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var address: Mailchimp.EcommerceStoresCartsPatch.Address?
        public var company: String?
        public var firstName: String?
        public var lastName: String?
        public var optInStatus: Bool?
        public var totalSpent: Mailchimp.EcommerceStoresCartsPatch.TotalSpent?

        public init(
            id: String? = nil,
            address: Mailchimp.EcommerceStoresCartsPatch.Address? = nil,
            company: String? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            optInStatus: Bool? = nil,
            totalSpent: Mailchimp.EcommerceStoresCartsPatch.TotalSpent? = nil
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

extension Mailchimp.EcommerceStoresCartsPatch.TotalSpent {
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

extension Mailchimp.EcommerceStoresCartsPatch {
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

extension Mailchimp.EcommerceStoresCartsPatch {
    public enum TotalSpent: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}
