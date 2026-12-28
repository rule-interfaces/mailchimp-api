public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Mailchimp
public import Mailchimp_API_Contracts_1
public import Mailchimp_API_Contracts_2
public import Mailchimp_API_Contracts_3
public import Mailchimp_API_Contracts_4
public import Mailchimp_API_Types

extension MailchimpContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var accountExports: MailchimpContracts1.AccountExports { get }
            var activityFeed: MailchimpContracts1.ActivityFeed { get }
            var audiences: MailchimpContracts1.Audiences { get }
            var segments: MailchimpContracts1.Segments { get }
            var authorizedApps: MailchimpContracts1.AuthorizedApps { get }
            var automations: MailchimpContracts1.Automations { get }
            var batchWebhooks: MailchimpContracts1.BatchWebhooks { get }
            var batches: MailchimpContracts1.Batches { get }
            var campaignFolders: MailchimpContracts1.CampaignFolders { get }
            var campaigns: MailchimpContracts1.Campaigns { get }
            var connectedSites: MailchimpContracts1.ConnectedSites { get }
            var conversations: MailchimpContracts1.Conversations { get }
            var customerJourneys: MailchimpContracts1.CustomerJourneys { get }
            var ecommerce: MailchimpContracts2.Ecommerce { get }
            var facebookAds: MailchimpContracts2.FacebookAds { get }
            var fileManager: MailchimpContracts2.FileManager { get }
            var landingPages: MailchimpContracts2.LandingPages { get }
            var lists: MailchimpContracts3.Lists { get }
            var ping: MailchimpContracts3.Ping { get }
            var reporting: MailchimpContracts3.Reporting { get }
            var reports: MailchimpContracts4.Reports { get }
            var searchCampaigns: MailchimpContracts4.SearchCampaigns { get }
            var smsCampaigns: MailchimpContracts4.SmsCampaigns { get }
            var searchMembers: MailchimpContracts4.SearchMembers { get }
            var templateFolders: MailchimpContracts4.TemplateFolders { get }
            var templates: MailchimpContracts4.Templates { get }
            var verifiedDomains: MailchimpContracts4.VerifiedDomains { get }
            func get(_ query: MailchimpContracts.API.Request.GetQuery) async throws(Mailchimp.Failure) -> MailchimpContracts.API.Reply.Get
        }
    }
}

extension MailchimpContracts.API: HTTP.Interface {}

extension MailchimpContracts.API.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0"
        HTTP.Segment("")
        HTTP.Query.form(MailchimpContracts.API.Request.GetQuery.self)
    }
}

extension MailchimpContracts.API {
    public enum Request {}
}

extension MailchimpContracts.API.Request {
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

extension MailchimpContracts.API {
    public enum Reply {}
}

extension MailchimpContracts.API.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts.API.Reply.Get.Links]?
        public var accountId: String?
        public var accountIndustry: String?
        public var accountName: String?
        public var accountTimezone: String?
        public var avatarUrl: String?
        public var contact: MailchimpContracts.API.Reply.Get.Contact?
        public var email: String?
        public var firstName: String?
        public var firstPayment: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var industryStats: MailchimpContracts.API.Reply.Get.IndustryStats?
        public var lastLogin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastName: String?
        public var loginId: String?
        public var memberSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var pricingPlanType: MailchimpContracts.API.Reply.Get.PricingPlanType?
        public var proEnabled: Bool?
        public var role: String?
        public var totalSubscribers: Int64?
        public var username: String?

        public init(
            links: [MailchimpContracts.API.Reply.Get.Links]? = nil,
            accountId: String? = nil,
            accountIndustry: String? = nil,
            accountName: String? = nil,
            accountTimezone: String? = nil,
            avatarUrl: String? = nil,
            contact: MailchimpContracts.API.Reply.Get.Contact? = nil,
            email: String? = nil,
            firstName: String? = nil,
            firstPayment: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            industryStats: MailchimpContracts.API.Reply.Get.IndustryStats? = nil,
            lastLogin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastName: String? = nil,
            loginId: String? = nil,
            memberSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            pricingPlanType: MailchimpContracts.API.Reply.Get.PricingPlanType? = nil,
            proEnabled: Bool? = nil,
            role: String? = nil,
            totalSubscribers: Int64? = nil,
            username: String? = nil
        ) {
            self.links = links
            self.accountId = accountId
            self.accountIndustry = accountIndustry
            self.accountName = accountName
            self.accountTimezone = accountTimezone
            self.avatarUrl = avatarUrl
            self.contact = contact
            self.email = email
            self.firstName = firstName
            self.firstPayment = firstPayment
            self.industryStats = industryStats
            self.lastLogin = lastLogin
            self.lastName = lastName
            self.loginId = loginId
            self.memberSince = memberSince
            self.pricingPlanType = pricingPlanType
            self.proEnabled = proEnabled
            self.role = role
            self.totalSubscribers = totalSubscribers
            self.username = username
        }
    }
}

extension MailchimpContracts.API.Reply.Get.Links.Method {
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

extension MailchimpContracts.API.Reply.Get.Links {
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

extension MailchimpContracts.API.Reply.Get.PricingPlanType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "monthly": .monthly
            case "pay_as_you_go": .payAsYouGo
            case "forever_free": .foreverFree
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .monthly: "monthly"
        case .payAsYouGo: "pay_as_you_go"
        case .foreverFree: "forever_free"
        case .other(let value): value
        }
    }
}

extension MailchimpContracts.API.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts.API.Reply.Get.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts.API.Reply.Get.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension MailchimpContracts.API.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Contact: Hashable, Sendable, JSON.Coded {
        public var addr1: String?
        public var addr2: String?
        public var city: String?
        public var company: String?
        public var country: String?
        public var state: String?
        public var zip: String?

        public init(addr1: String? = nil, addr2: String? = nil, city: String? = nil, company: String? = nil, country: String? = nil, state: String? = nil, zip: String? = nil) {
            self.addr1 = addr1
            self.addr2 = addr2
            self.city = city
            self.company = company
            self.country = country
            self.state = state
            self.zip = zip
        }
    }
}

extension MailchimpContracts.API.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndustryStats: Hashable, Sendable, JSON.Coded {
        public var bounceRate: Double?
        public var clickRate: Double?
        public var openRate: Double?

        public init(bounceRate: Double? = nil, clickRate: Double? = nil, openRate: Double? = nil) {
            self.bounceRate = bounceRate
            self.clickRate = clickRate
            self.openRate = openRate
        }
    }
}

extension MailchimpContracts.API.Reply.Get {
    public enum PricingPlanType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case monthly
        case payAsYouGo
        case foreverFree
        case other(String)
    }
}

extension MailchimpContracts.API {
    public typealias AccountExports = MailchimpContracts1.AccountExports
}

extension MailchimpContracts.API {
    public typealias ActivityFeed = MailchimpContracts1.ActivityFeed
}

extension MailchimpContracts.API {
    public typealias Audiences = MailchimpContracts1.Audiences
}

extension MailchimpContracts.API {
    public typealias Segments = MailchimpContracts1.Segments
}

extension MailchimpContracts.API {
    public typealias AuthorizedApps = MailchimpContracts1.AuthorizedApps
}

extension MailchimpContracts.API {
    public typealias Automations = MailchimpContracts1.Automations
}

extension MailchimpContracts.API {
    public typealias BatchWebhooks = MailchimpContracts1.BatchWebhooks
}

extension MailchimpContracts.API {
    public typealias Batches = MailchimpContracts1.Batches
}

extension MailchimpContracts.API {
    public typealias CampaignFolders = MailchimpContracts1.CampaignFolders
}

extension MailchimpContracts.API {
    public typealias Campaigns = MailchimpContracts1.Campaigns
}

extension MailchimpContracts.API {
    public typealias ConnectedSites = MailchimpContracts1.ConnectedSites
}

extension MailchimpContracts.API {
    public typealias Conversations = MailchimpContracts1.Conversations
}

extension MailchimpContracts.API {
    public typealias CustomerJourneys = MailchimpContracts1.CustomerJourneys
}

extension MailchimpContracts.API {
    public typealias Ecommerce = MailchimpContracts2.Ecommerce
}

extension MailchimpContracts.API {
    public typealias FacebookAds = MailchimpContracts2.FacebookAds
}

extension MailchimpContracts.API {
    public typealias FileManager = MailchimpContracts2.FileManager
}

extension MailchimpContracts.API {
    public typealias LandingPages = MailchimpContracts2.LandingPages
}

extension MailchimpContracts.API {
    public typealias Lists = MailchimpContracts3.Lists
}

extension MailchimpContracts.API {
    public typealias Ping = MailchimpContracts3.Ping
}

extension MailchimpContracts.API {
    public typealias Reporting = MailchimpContracts3.Reporting
}

extension MailchimpContracts.API {
    public typealias Reports = MailchimpContracts4.Reports
}

extension MailchimpContracts.API {
    public typealias SearchCampaigns = MailchimpContracts4.SearchCampaigns
}

extension MailchimpContracts.API {
    public typealias SmsCampaigns = MailchimpContracts4.SmsCampaigns
}

extension MailchimpContracts.API {
    public typealias SearchMembers = MailchimpContracts4.SearchMembers
}

extension MailchimpContracts.API {
    public typealias TemplateFolders = MailchimpContracts4.TemplateFolders
}

extension MailchimpContracts.API {
    public typealias Templates = MailchimpContracts4.Templates
}

extension MailchimpContracts.API {
    public typealias VerifiedDomains = MailchimpContracts4.VerifiedDomains
}
