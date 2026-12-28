public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Mailchimp_Publications

extension Mailchimp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriberList: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [Mailchimp.SubscriberList.Links]?
        public var beamerAddress: String?
        public var campaignDefaults: Mailchimp.SubscriberList.CampaignDefaults?
        public var contact: Mailchimp.SubscriberList.Contact?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var doubleOptin: Bool?
        public var emailTypeOption: Bool?
        public var hasWelcome: Bool?
        public var id: String?
        public var listRating: Int64?
        public var marketingPermissions: Bool?
        public var modules: [String]?
        public var name: String?
        public var notifyOnSubscribe: String?
        public var notifyOnUnsubscribe: String?
        public var permissionReminder: String?
        public var stats: Mailchimp.SubscriberList.Stats?
        public var subscribeUrlLong: String?
        public var subscribeUrlShort: String?
        public var useArchiveBar: Bool?
        public var visibility: Mailchimp.SubscriberList.Visibility?
        public var webId: Int64?

        @inline(never)
        public init(
            links: [Mailchimp.SubscriberList.Links]? = nil,
            beamerAddress: String? = nil,
            campaignDefaults: Mailchimp.SubscriberList.CampaignDefaults? = nil,
            contact: Mailchimp.SubscriberList.Contact? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            doubleOptin: Bool? = nil,
            emailTypeOption: Bool? = nil,
            hasWelcome: Bool? = nil,
            id: String? = nil,
            listRating: Int64? = nil,
            marketingPermissions: Bool? = nil,
            modules: [String]? = nil,
            name: String? = nil,
            notifyOnSubscribe: String? = nil,
            notifyOnUnsubscribe: String? = nil,
            permissionReminder: String? = nil,
            stats: Mailchimp.SubscriberList.Stats? = nil,
            subscribeUrlLong: String? = nil,
            subscribeUrlShort: String? = nil,
            useArchiveBar: Bool? = nil,
            visibility: Mailchimp.SubscriberList.Visibility? = nil,
            webId: Int64? = nil
        ) {
            self.links = links
            self.beamerAddress = beamerAddress
            self.campaignDefaults = campaignDefaults
            self.contact = contact
            self.dateCreated = dateCreated
            self.doubleOptin = doubleOptin
            self.emailTypeOption = emailTypeOption
            self.hasWelcome = hasWelcome
            self.id = id
            self.listRating = listRating
            self.marketingPermissions = marketingPermissions
            self.modules = modules
            self.name = name
            self.notifyOnSubscribe = notifyOnSubscribe
            self.notifyOnUnsubscribe = notifyOnUnsubscribe
            self.permissionReminder = permissionReminder
            self.stats = stats
            self.subscribeUrlLong = subscribeUrlLong
            self.subscribeUrlShort = subscribeUrlShort
            self.useArchiveBar = useArchiveBar
            self.visibility = visibility
            self.webId = webId
        }
    }
}

extension Mailchimp.SubscriberList.Links.Method {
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

extension Mailchimp.SubscriberList.Links {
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

extension Mailchimp.SubscriberList.Visibility {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pub": .pub
            case "prv": .prv
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pub: "pub"
        case .prv: "prv"
        case .other(let value): value
        }
    }
}

extension Mailchimp.SubscriberList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: Mailchimp.SubscriberList.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: Mailchimp.SubscriberList.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension Mailchimp.SubscriberList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CampaignDefaults: Hashable, Sendable, JSON.Coded {
        public var fromEmail: String?
        public var fromName: String?
        public var language: String?
        public var subject: String?

        public init(fromEmail: String? = nil, fromName: String? = nil, language: String? = nil, subject: String? = nil) {
            self.fromEmail = fromEmail
            self.fromName = fromName
            self.language = language
            self.subject = subject
        }
    }
}

extension Mailchimp.SubscriberList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Contact: Hashable, Sendable, JSON.Coded {
        public var address1: String?
        public var address2: String?
        public var city: String?
        public var company: String?
        public var country: String?
        public var phone: String?
        public var state: String?
        public var zip: String?

        public init(
            address1: String? = nil,
            address2: String? = nil,
            city: String? = nil,
            company: String? = nil,
            country: String? = nil,
            phone: String? = nil,
            state: String? = nil,
            zip: String? = nil
        ) {
            self.address1 = address1
            self.address2 = address2
            self.city = city
            self.company = company
            self.country = country
            self.phone = phone
            self.state = state
            self.zip = zip
        }
    }
}

extension Mailchimp.SubscriberList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Stats: Hashable, Sendable, JSON.Coded {
        public var avgSubRate: Double?
        public var avgUnsubRate: Double?
        public var campaignCount: Int64?
        public var campaignLastSent: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var cleanedCount: Int64?
        public var cleanedCountSinceSend: Int64?
        public var clickRate: Double?
        public var lastSubDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastUnsubDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var memberCount: Int64?
        public var memberCountSinceSend: Int64?
        public var mergeFieldCount: Int64?
        public var openRate: Double?
        public var targetSubRate: Double?
        public var totalContacts: Int64?
        public var unsubscribeCount: Int64?
        public var unsubscribeCountSinceSend: Int64?

        public init(
            avgSubRate: Double? = nil,
            avgUnsubRate: Double? = nil,
            campaignCount: Int64? = nil,
            campaignLastSent: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            cleanedCount: Int64? = nil,
            cleanedCountSinceSend: Int64? = nil,
            clickRate: Double? = nil,
            lastSubDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastUnsubDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            memberCount: Int64? = nil,
            memberCountSinceSend: Int64? = nil,
            mergeFieldCount: Int64? = nil,
            openRate: Double? = nil,
            targetSubRate: Double? = nil,
            totalContacts: Int64? = nil,
            unsubscribeCount: Int64? = nil,
            unsubscribeCountSinceSend: Int64? = nil
        ) {
            self.avgSubRate = avgSubRate
            self.avgUnsubRate = avgUnsubRate
            self.campaignCount = campaignCount
            self.campaignLastSent = campaignLastSent
            self.cleanedCount = cleanedCount
            self.cleanedCountSinceSend = cleanedCountSinceSend
            self.clickRate = clickRate
            self.lastSubDate = lastSubDate
            self.lastUnsubDate = lastUnsubDate
            self.memberCount = memberCount
            self.memberCountSinceSend = memberCountSinceSend
            self.mergeFieldCount = mergeFieldCount
            self.openRate = openRate
            self.targetSubRate = targetSubRate
            self.totalContacts = totalContacts
            self.unsubscribeCount = unsubscribeCount
            self.unsubscribeCountSinceSend = unsubscribeCountSinceSend
        }
    }
}

extension Mailchimp.SubscriberList {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pub
        case prv
        case other(String)
    }
}
