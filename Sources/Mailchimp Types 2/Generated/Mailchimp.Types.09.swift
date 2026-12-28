public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Mailchimp_Publications

extension Mailchimp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListMembers: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [Mailchimp.ListMembers.Links]?
        public var consentsToOneToOneMessaging: Bool?
        public var contactId: String?
        public var dateAdded: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var emailAddress: String?
        public var emailClient: String?
        public var emailType: JSON?
        public var id: String?
        public var interests: [String: Bool]?
        public var ipOpt: String?
        public var ipSignup: String?
        public var language: String?
        public var lastChanged: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastNote: Mailchimp.ListMembers.LastNote?
        public var listId: String?
        public var location: Mailchimp.ListMembers.Location?
        public var marketingPermissions: [Mailchimp.ListMembers.MarketingPermissions]?
        public var memberRating: Int64?
        public var mergeFields: JSON?
        public var smsPhoneNumber: String?
        public var smsSubscriptionLastUpdated: String?
        public var smsSubscriptionStatus: Mailchimp.ListMembers.SmsSubscriptionStatus?
        public var source: String?
        public var stats: Mailchimp.ListMembers.Stats?
        public var status: Mailchimp.ListMembers.Status?
        public var tags: [Mailchimp.ListMembers.Tags]?
        public var tagsCount: Int64?
        public var timestampOpt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var timestampSignup: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var uniqueEmailId: String?
        public var unsubscribeReason: String?
        public var vip: Bool?
        public var webId: Int64?

        @inline(never)
        public init(
            links: [Mailchimp.ListMembers.Links]? = nil,
            consentsToOneToOneMessaging: Bool? = nil,
            contactId: String? = nil,
            dateAdded: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            emailAddress: String? = nil,
            emailClient: String? = nil,
            emailType: JSON? = nil,
            id: String? = nil,
            interests: [String: Bool]? = nil,
            ipOpt: String? = nil,
            ipSignup: String? = nil,
            language: String? = nil,
            lastChanged: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastNote: Mailchimp.ListMembers.LastNote? = nil,
            listId: String? = nil,
            location: Mailchimp.ListMembers.Location? = nil,
            marketingPermissions: [Mailchimp.ListMembers.MarketingPermissions]? = nil,
            memberRating: Int64? = nil,
            mergeFields: JSON? = nil,
            smsPhoneNumber: String? = nil,
            smsSubscriptionLastUpdated: String? = nil,
            smsSubscriptionStatus: Mailchimp.ListMembers.SmsSubscriptionStatus? = nil,
            source: String? = nil,
            stats: Mailchimp.ListMembers.Stats? = nil,
            status: Mailchimp.ListMembers.Status? = nil,
            tags: [Mailchimp.ListMembers.Tags]? = nil,
            tagsCount: Int64? = nil,
            timestampOpt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            timestampSignup: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            uniqueEmailId: String? = nil,
            unsubscribeReason: String? = nil,
            vip: Bool? = nil,
            webId: Int64? = nil
        ) {
            self.links = links
            self.consentsToOneToOneMessaging = consentsToOneToOneMessaging
            self.contactId = contactId
            self.dateAdded = dateAdded
            self.emailAddress = emailAddress
            self.emailClient = emailClient
            self.emailType = emailType
            self.id = id
            self.interests = interests
            self.ipOpt = ipOpt
            self.ipSignup = ipSignup
            self.language = language
            self.lastChanged = lastChanged
            self.lastNote = lastNote
            self.listId = listId
            self.location = location
            self.marketingPermissions = marketingPermissions
            self.memberRating = memberRating
            self.mergeFields = mergeFields
            self.smsPhoneNumber = smsPhoneNumber
            self.smsSubscriptionLastUpdated = smsSubscriptionLastUpdated
            self.smsSubscriptionStatus = smsSubscriptionStatus
            self.source = source
            self.stats = stats
            self.status = status
            self.tags = tags
            self.tagsCount = tagsCount
            self.timestampOpt = timestampOpt
            self.timestampSignup = timestampSignup
            self.uniqueEmailId = uniqueEmailId
            self.unsubscribeReason = unsubscribeReason
            self.vip = vip
            self.webId = webId
        }
    }
}

extension Mailchimp.ListMembers.Links.Method {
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

extension Mailchimp.ListMembers.Links {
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

extension Mailchimp.ListMembers.SmsSubscriptionStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "subscribed": .subscribed
            case "unsubscribed": .unsubscribed
            case "nonsubscribed": .nonsubscribed
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .subscribed: "subscribed"
        case .unsubscribed: "unsubscribed"
        case .nonsubscribed: "nonsubscribed"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Mailchimp.ListMembers.Stats {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EcommerceData: Hashable, Sendable, JSON.Coded {
        public var currencyCode: String?
        public var numberOfOrders: Double?
        public var totalRevenue: Double?

        public init(currencyCode: String? = nil, numberOfOrders: Double? = nil, totalRevenue: Double? = nil) {
            self.currencyCode = currencyCode
            self.numberOfOrders = numberOfOrders
            self.totalRevenue = totalRevenue
        }
    }
}

extension Mailchimp.ListMembers.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "subscribed": .subscribed
            case "unsubscribed": .unsubscribed
            case "cleaned": .cleaned
            case "pending": .pending
            case "transactional": .transactional
            case "archived": .archived
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .subscribed: "subscribed"
        case .unsubscribed: "unsubscribed"
        case .cleaned: "cleaned"
        case .pending: "pending"
        case .transactional: "transactional"
        case .archived: "archived"
        case .other(let value): value
        }
    }
}

extension Mailchimp.ListMembers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: Mailchimp.ListMembers.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: Mailchimp.ListMembers.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension Mailchimp.ListMembers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LastNote: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdBy: String?
        public var note: String?
        public var noteId: Int64?

        public init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, createdBy: String? = nil, note: String? = nil, noteId: Int64? = nil) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.note = note
            self.noteId = noteId
        }
    }
}

extension Mailchimp.ListMembers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Location: Hashable, Sendable, JSON.Coded {
        public var countryCode: String?
        public var dstoff: Int64?
        public var gmtoff: Int64?
        public var latitude: Double?
        public var longitude: Double?
        public var region: String?
        public var timezone: String?

        public init(countryCode: String? = nil, dstoff: Int64? = nil, gmtoff: Int64? = nil, latitude: Double? = nil, longitude: Double? = nil, region: String? = nil, timezone: String? = nil) {
            self.countryCode = countryCode
            self.dstoff = dstoff
            self.gmtoff = gmtoff
            self.latitude = latitude
            self.longitude = longitude
            self.region = region
            self.timezone = timezone
        }
    }
}

extension Mailchimp.ListMembers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MarketingPermissions: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var marketingPermissionId: String?
        public var text: String?

        public init(enabled: Bool? = nil, marketingPermissionId: String? = nil, text: String? = nil) {
            self.enabled = enabled
            self.marketingPermissionId = marketingPermissionId
            self.text = text
        }
    }
}

extension Mailchimp.ListMembers {
    public enum SmsSubscriptionStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case subscribed
        case unsubscribed
        case nonsubscribed
        case pending
        case other(String)
    }
}

extension Mailchimp.ListMembers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Stats: Hashable, Sendable, JSON.Coded {
        public var avgClickRate: Double?
        public var avgOpenRate: Double?
        public var ecommerceData: Mailchimp.ListMembers.Stats.EcommerceData?

        public init(avgClickRate: Double? = nil, avgOpenRate: Double? = nil, ecommerceData: Mailchimp.ListMembers.Stats.EcommerceData? = nil) {
            self.avgClickRate = avgClickRate
            self.avgOpenRate = avgOpenRate
            self.ecommerceData = ecommerceData
        }
    }
}

extension Mailchimp.ListMembers {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case subscribed
        case unsubscribed
        case cleaned
        case pending
        case transactional
        case archived
        case other(String)
    }
}

extension Mailchimp.ListMembers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tags: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var name: String?

        public init(id: Int64? = nil, name: String? = nil) {
            self.id = id
            self.name = name
        }
    }
}
