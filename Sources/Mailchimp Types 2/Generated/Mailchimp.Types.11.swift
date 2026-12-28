public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Mailchimp_Publications

extension Mailchimp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListsSegmentsMembers: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [Mailchimp.ListsSegmentsMembers.Links]?
        public var emailAddress: String?
        public var emailClient: String?
        public var emailType: String?
        public var fullName: String?
        public var id: String?
        public var interests: [String: Bool]?
        public var ipOpt: String?
        public var ipSignup: String?
        public var language: String?
        public var lastChanged: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastNote: Mailchimp.ListsSegmentsMembers.LastNote?
        public var listId: String?
        public var location: Mailchimp.ListsSegmentsMembers.Location?
        public var memberRating: Int64?
        public var mergeFields: JSON?
        public var stats: Mailchimp.ListsSegmentsMembers.Stats?
        public var status: Mailchimp.ListsSegmentsMembers.Status?
        public var timestampOpt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var timestampSignup: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var uniqueEmailId: String?
        public var vip: Bool?

        public init(
            links: [Mailchimp.ListsSegmentsMembers.Links]? = nil,
            emailAddress: String? = nil,
            emailClient: String? = nil,
            emailType: String? = nil,
            fullName: String? = nil,
            id: String? = nil,
            interests: [String: Bool]? = nil,
            ipOpt: String? = nil,
            ipSignup: String? = nil,
            language: String? = nil,
            lastChanged: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastNote: Mailchimp.ListsSegmentsMembers.LastNote? = nil,
            listId: String? = nil,
            location: Mailchimp.ListsSegmentsMembers.Location? = nil,
            memberRating: Int64? = nil,
            mergeFields: JSON? = nil,
            stats: Mailchimp.ListsSegmentsMembers.Stats? = nil,
            status: Mailchimp.ListsSegmentsMembers.Status? = nil,
            timestampOpt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            timestampSignup: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            uniqueEmailId: String? = nil,
            vip: Bool? = nil
        ) {
            self.links = links
            self.emailAddress = emailAddress
            self.emailClient = emailClient
            self.emailType = emailType
            self.fullName = fullName
            self.id = id
            self.interests = interests
            self.ipOpt = ipOpt
            self.ipSignup = ipSignup
            self.language = language
            self.lastChanged = lastChanged
            self.lastNote = lastNote
            self.listId = listId
            self.location = location
            self.memberRating = memberRating
            self.mergeFields = mergeFields
            self.stats = stats
            self.status = status
            self.timestampOpt = timestampOpt
            self.timestampSignup = timestampSignup
            self.uniqueEmailId = uniqueEmailId
            self.vip = vip
        }
    }
}

extension Mailchimp.ListsSegmentsMembers.Links.Method {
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

extension Mailchimp.ListsSegmentsMembers.Links {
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

extension Mailchimp.ListsSegmentsMembers.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "subscribed": .subscribed
            case "unsubscribed": .unsubscribed
            case "cleaned": .cleaned
            case "pending": .pending
            case "transactional": .transactional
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
        case .other(let value): value
        }
    }
}

extension Mailchimp.ListsSegmentsMembers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: Mailchimp.ListsSegmentsMembers.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: Mailchimp.ListsSegmentsMembers.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension Mailchimp.ListsSegmentsMembers {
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

extension Mailchimp.ListsSegmentsMembers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Location: Hashable, Sendable, JSON.Coded {
        public var countryCode: String?
        public var dstoff: Int64?
        public var gmtoff: Int64?
        public var latitude: Double?
        public var longitude: Double?
        public var timezone: String?

        public init(countryCode: String? = nil, dstoff: Int64? = nil, gmtoff: Int64? = nil, latitude: Double? = nil, longitude: Double? = nil, timezone: String? = nil) {
            self.countryCode = countryCode
            self.dstoff = dstoff
            self.gmtoff = gmtoff
            self.latitude = latitude
            self.longitude = longitude
            self.timezone = timezone
        }
    }
}

extension Mailchimp.ListsSegmentsMembers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Stats: Hashable, Sendable, JSON.Coded {
        public var avgClickRate: Double?
        public var avgOpenRate: Double?

        public init(avgClickRate: Double? = nil, avgOpenRate: Double? = nil) {
            self.avgClickRate = avgClickRate
            self.avgOpenRate = avgOpenRate
        }
    }
}

extension Mailchimp.ListsSegmentsMembers {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case subscribed
        case unsubscribed
        case cleaned
        case pending
        case transactional
        case other(String)
    }
}
