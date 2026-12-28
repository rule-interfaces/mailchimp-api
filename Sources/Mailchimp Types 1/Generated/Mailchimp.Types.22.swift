public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Mailchimp_Publications

extension Mailchimp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ECommerceStore: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [Mailchimp.ECommerceStore.Links]?
        public var address: Mailchimp.ECommerceStore.Address?
        public var automations: Mailchimp.ECommerceStore.Automations?
        public var connectedSite: Mailchimp.ECommerceStore.ConnectedSite?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var currencyCode: String?
        public var domain: String?
        public var emailAddress: String?
        public var id: String?
        public var isSyncing: Bool?
        public var listId: String?
        public var listIsActive: Bool?
        public var moneyFormat: String?
        public var name: String?
        public var phone: String?
        public var platform: String?
        public var primaryLocale: String?
        public var timezone: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            links: [Mailchimp.ECommerceStore.Links]? = nil,
            address: Mailchimp.ECommerceStore.Address? = nil,
            automations: Mailchimp.ECommerceStore.Automations? = nil,
            connectedSite: Mailchimp.ECommerceStore.ConnectedSite? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            currencyCode: String? = nil,
            domain: String? = nil,
            emailAddress: String? = nil,
            id: String? = nil,
            isSyncing: Bool? = nil,
            listId: String? = nil,
            listIsActive: Bool? = nil,
            moneyFormat: String? = nil,
            name: String? = nil,
            phone: String? = nil,
            platform: String? = nil,
            primaryLocale: String? = nil,
            timezone: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.links = links
            self.address = address
            self.automations = automations
            self.connectedSite = connectedSite
            self.createdAt = createdAt
            self.currencyCode = currencyCode
            self.domain = domain
            self.emailAddress = emailAddress
            self.id = id
            self.isSyncing = isSyncing
            self.listId = listId
            self.listIsActive = listIsActive
            self.moneyFormat = moneyFormat
            self.name = name
            self.phone = phone
            self.platform = platform
            self.primaryLocale = primaryLocale
            self.timezone = timezone
            self.updatedAt = updatedAt
        }
    }
}

extension Mailchimp.ECommerceStore.Links.Method {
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

extension Mailchimp.ECommerceStore.Links {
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

extension Mailchimp.ECommerceStore.Automations.AbandonedBrowse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "save": .save
            case "sending": .sending
            case "paused": .paused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .save: "save"
        case .sending: "sending"
        case .paused: "paused"
        case .other(let value): value
        }
    }
}

extension Mailchimp.ECommerceStore.Automations.AbandonedBrowse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case save
        case sending
        case paused
        case other(String)
    }
}

extension Mailchimp.ECommerceStore.Automations.AbandonedCart.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "save": .save
            case "sending": .sending
            case "paused": .paused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .save: "save"
        case .sending: "sending"
        case .paused: "paused"
        case .other(let value): value
        }
    }
}

extension Mailchimp.ECommerceStore.Automations.AbandonedCart {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case save
        case sending
        case paused
        case other(String)
    }
}

extension Mailchimp.ECommerceStore.Automations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AbandonedBrowse: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var isSupported: Bool?
        public var status: Mailchimp.ECommerceStore.Automations.AbandonedBrowse.Status?

        public init(id: String? = nil, isSupported: Bool? = nil, status: Mailchimp.ECommerceStore.Automations.AbandonedBrowse.Status? = nil) {
            self.id = id
            self.isSupported = isSupported
            self.status = status
        }
    }
}

extension Mailchimp.ECommerceStore.Automations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AbandonedCart: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var isSupported: Bool?
        public var status: Mailchimp.ECommerceStore.Automations.AbandonedCart.Status?

        public init(id: String? = nil, isSupported: Bool? = nil, status: Mailchimp.ECommerceStore.Automations.AbandonedCart.Status? = nil) {
            self.id = id
            self.isSupported = isSupported
            self.status = status
        }
    }
}

extension Mailchimp.ECommerceStore.ConnectedSite {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SiteScript: Hashable, Sendable, JSON.Coded {
        public var fragment: String?
        public var url: String?

        public init(fragment: String? = nil, url: String? = nil) {
            self.fragment = fragment
            self.url = url
        }
    }
}

extension Mailchimp.ECommerceStore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: Mailchimp.ECommerceStore.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: Mailchimp.ECommerceStore.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension Mailchimp.ECommerceStore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Address: Hashable, Sendable, JSON.Coded {
        public var address1: String?
        public var address2: String?
        public var city: String?
        public var country: String?
        public var countryCode: String?
        public var latitude: Double?
        public var longitude: Double?
        public var postalCode: String?
        public var province: String?
        public var provinceCode: String?

        public init(
            address1: String? = nil,
            address2: String? = nil,
            city: String? = nil,
            country: String? = nil,
            countryCode: String? = nil,
            latitude: Double? = nil,
            longitude: Double? = nil,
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

extension Mailchimp.ECommerceStore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Automations: Hashable, Sendable, JSON.Coded {
        public var abandonedBrowse: Mailchimp.ECommerceStore.Automations.AbandonedBrowse?
        public var abandonedCart: Mailchimp.ECommerceStore.Automations.AbandonedCart?

        public init(abandonedBrowse: Mailchimp.ECommerceStore.Automations.AbandonedBrowse? = nil, abandonedCart: Mailchimp.ECommerceStore.Automations.AbandonedCart? = nil) {
            self.abandonedBrowse = abandonedBrowse
            self.abandonedCart = abandonedCart
        }
    }
}

extension Mailchimp.ECommerceStore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectedSite: Hashable, Sendable, JSON.Coded {
        public var siteForeignId: String?
        public var siteScript: Mailchimp.ECommerceStore.ConnectedSite.SiteScript?

        public init(siteForeignId: String? = nil, siteScript: Mailchimp.ECommerceStore.ConnectedSite.SiteScript? = nil) {
            self.siteForeignId = siteForeignId
            self.siteScript = siteScript
        }
    }
}
