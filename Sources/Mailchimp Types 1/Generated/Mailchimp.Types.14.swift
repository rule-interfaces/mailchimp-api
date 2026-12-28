public import JSON
public import JSON_Macros
public import Mailchimp_Publications

extension Mailchimp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EcommerceStoresCartsPost: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var address: Mailchimp.EcommerceStoresCartsPost.Address?
        public var company: String?
        public var emailAddress: String?
        public var firstName: String?
        public var lastName: String?
        public var optInStatus: Bool?

        public init(
            id: String,
            address: Mailchimp.EcommerceStoresCartsPost.Address? = nil,
            company: String? = nil,
            emailAddress: String? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            optInStatus: Bool? = nil
        ) {
            self.id = id
            self.address = address
            self.company = company
            self.emailAddress = emailAddress
            self.firstName = firstName
            self.lastName = lastName
            self.optInStatus = optInStatus
        }
    }
}

extension Mailchimp.EcommerceStoresCartsPost {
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
