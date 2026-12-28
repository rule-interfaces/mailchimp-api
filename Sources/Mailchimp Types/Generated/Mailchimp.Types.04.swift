public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Mailchimp_Publications
public import Mailchimp_Types_1

extension Mailchimp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Campaign: Hashable, Sendable, JSON.Coded {
        public var type: Mailchimp.Campaign.TypeValue
        @Named("_links")
        public var links: [Mailchimp.Campaign.Links]?
        public var abSplitOpts: Mailchimp.ABTestingOptions?
        public var archiveUrl: String?
        public var contentType: String?
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var deliveryStatus: Mailchimp.Campaign.DeliveryStatus?
        public var emailsSent: Int64?
        public var id: String?
        public var longArchiveUrl: String?
        public var needsBlockRefresh: Bool?
        public var parentCampaignId: String?
        public var recipients: Mailchimp.Campaign.Recipients?
        public var reportSummary: Mailchimp.Campaign.ReportSummary?
        public var resendable: Bool?
        public var rssOpts: Mailchimp.Campaign.RssOpts?
        public var sendTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var settings: Mailchimp.Campaign.Settings?
        public var socialCard: Mailchimp.Campaign.SocialCard?
        public var status: Mailchimp.Campaign.Status?
        public var tracking: Mailchimp.CampaignTrackingOptions?
        public var variateSettings: Mailchimp.Campaign.VariateSettings?
        public var webId: Int64?

        @inline(never)
        public init(
            type: Mailchimp.Campaign.TypeValue,
            links: [Mailchimp.Campaign.Links]? = nil,
            abSplitOpts: Mailchimp.ABTestingOptions? = nil,
            archiveUrl: String? = nil,
            contentType: String? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deliveryStatus: Mailchimp.Campaign.DeliveryStatus? = nil,
            emailsSent: Int64? = nil,
            id: String? = nil,
            longArchiveUrl: String? = nil,
            needsBlockRefresh: Bool? = nil,
            parentCampaignId: String? = nil,
            recipients: Mailchimp.Campaign.Recipients? = nil,
            reportSummary: Mailchimp.Campaign.ReportSummary? = nil,
            resendable: Bool? = nil,
            rssOpts: Mailchimp.Campaign.RssOpts? = nil,
            sendTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            settings: Mailchimp.Campaign.Settings? = nil,
            socialCard: Mailchimp.Campaign.SocialCard? = nil,
            status: Mailchimp.Campaign.Status? = nil,
            tracking: Mailchimp.CampaignTrackingOptions? = nil,
            variateSettings: Mailchimp.Campaign.VariateSettings? = nil,
            webId: Int64? = nil
        ) {
            self.type = type
            self.links = links
            self.abSplitOpts = abSplitOpts
            self.archiveUrl = archiveUrl
            self.contentType = contentType
            self.createTime = createTime
            self.deliveryStatus = deliveryStatus
            self.emailsSent = emailsSent
            self.id = id
            self.longArchiveUrl = longArchiveUrl
            self.needsBlockRefresh = needsBlockRefresh
            self.parentCampaignId = parentCampaignId
            self.recipients = recipients
            self.reportSummary = reportSummary
            self.resendable = resendable
            self.rssOpts = rssOpts
            self.sendTime = sendTime
            self.settings = settings
            self.socialCard = socialCard
            self.status = status
            self.tracking = tracking
            self.variateSettings = variateSettings
            self.webId = webId
        }
    }
}

extension Mailchimp.Campaign.Links.Method {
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

extension Mailchimp.Campaign.Links {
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

extension Mailchimp.Campaign.DeliveryStatus.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "delivering": .delivering
            case "delivered": .delivered
            case "canceling": .canceling
            case "canceled": .canceled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .delivering: "delivering"
        case .delivered: "delivered"
        case .canceling: "canceling"
        case .canceled: "canceled"
        case .other(let value): value
        }
    }
}

extension Mailchimp.Campaign.DeliveryStatus {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case delivering
        case delivered
        case canceling
        case canceled
        case other(String)
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.AimSegment.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "open": .open
            case "click": .click
            case "sent": .sent
            case "noopen": .noopen
            case "noclick": .noclick
            case "nosent": .nosent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "open"
        case .click: "click"
        case .sent: "sent"
        case .noopen: "noopen"
        case .noclick: "noclick"
        case .nosent: "nosent"
        case .other(let value): value
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.AimSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case click
        case sent
        case noopen
        case noclick
        case nosent
        case other(String)
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.AutomationSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.AutomationSegment.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "started": .started
            case "completed": .completed
            case "not_started": .notStarted
            case "not_completed": .notCompleted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .started: "started"
        case .completed: "completed"
        case .notStarted: "not_started"
        case .notCompleted: "not_completed"
        case .other(let value): value
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.AutomationSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case automation
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.AutomationSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case started
        case completed
        case notStarted
        case notCompleted
        case other(String)
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.PollActivitySegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.PollActivitySegment.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "member": .member
            case "notmember": .notmember
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .member: "member"
        case .notmember: "notmember"
        case .other(let value): value
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.PollActivitySegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case poll
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.PollActivitySegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case member
        case notmember
        case other(String)
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.ConversationSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.ConversationSegment.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "member": .member
            case "notmember": .notmember
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .member: "member"
        case .notmember: "notmember"
        case .other(let value): value
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.ConversationSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case conversation
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.ConversationSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case member
        case notmember
        case other(String)
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.DateSegment.Field {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "timestamp_opt": .timestampOpt
            case "info_changed": .infoChanged
            case "ecomm_date": .ecommDate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .timestampOpt: "timestamp_opt"
        case .infoChanged: "info_changed"
        case .ecommDate: "ecomm_date"
        case .other(let value): value
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.DateSegment.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "greater": .greater
            case "less": .less
            case "is": .`is`
            case "not": .not
            case "blank": .blank
            case "blank_not": .blankNot
            case "within": .within
            case "notwithin": .notwithin
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .greater: "greater"
        case .less: "less"
        case .`is`: "is"
        case .not: "not"
        case .blank: "blank"
        case .blankNot: "blank_not"
        case .within: "within"
        case .notwithin: "notwithin"
        case .other(let value): value
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.DateSegment {
    public enum Field: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case timestampOpt
        case infoChanged
        case ecommDate
        case other(String)
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.DateSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case greater
        case less
        case `is`
        case not
        case blank
        case blankNot
        case within
        case notwithin
        case other(String)
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EmailClientSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EmailClientSegment.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "client_is": .clientIs
            case "client_not": .clientNot
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .clientIs: "client_is"
        case .clientNot: "client_not"
        case .other(let value): value
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EmailClientSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case emailClient = "email_client"
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EmailClientSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case clientIs
        case clientNot
        case other(String)
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.LanguageSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.LanguageSegment.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "is": .`is`
            case "not": .not
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`is`: "is"
        case .not: "not"
        case .other(let value): value
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.LanguageSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case language
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.LanguageSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case not
        case other(String)
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.MemberRatingSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.MemberRatingSegment.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "is": .`is`
            case "not": .not
            case "greater": .greater
            case "less": .less
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`is`: "is"
        case .not: "not"
        case .greater: "greater"
        case .less: "less"
        case .other(let value): value
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.MemberRatingSegment.Value {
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

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.MemberRatingSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rating
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.MemberRatingSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case not
        case greater
        case less
        case other(String)
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.MemberRatingSegment {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SignupSourceSegment.ConditionType {
    public var description: String { rawValue }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SignupSourceSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SignupSourceSegment.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "source_is": .sourceIs
            case "source_not": .sourceNot
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sourceIs: "source_is"
        case .sourceNot: "source_not"
        case .other(let value): value
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SignupSourceSegment {
    public enum ConditionType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signupSource = "SignupSource"
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SignupSourceSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case source
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SignupSourceSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sourceIs
        case sourceNot
        case other(String)
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SurveyMonkeySegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SurveyMonkeySegment.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "started": .started
            case "completed": .completed
            case "not_started": .notStarted
            case "not_completed": .notCompleted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .started: "started"
        case .completed: "completed"
        case .notStarted: "not_started"
        case .notCompleted: "not_completed"
        case .other(let value): value
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SurveyMonkeySegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case surveyMonkey = "survey_monkey"
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SurveyMonkeySegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case started
        case completed
        case notStarted
        case notCompleted
        case other(String)
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.VipSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.VipSegment.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "member": .member
            case "notmember": .notmember
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .member: "member"
        case .notmember: "notmember"
        case .other(let value): value
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.VipSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gmonkey
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.VipSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case member
        case notmember
        case other(String)
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.InterestsSegment.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "interestcontains": .interestcontains
            case "interestcontainsall": .interestcontainsall
            case "interestnotcontains": .interestnotcontains
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .interestcontains: "interestcontains"
        case .interestcontainsall: "interestcontainsall"
        case .interestnotcontains: "interestnotcontains"
        case .other(let value): value
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.InterestsSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case interestcontains
        case interestcontainsall
        case interestnotcontains
        case other(String)
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EcommerceCategorySegment.Field {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ecomm_cat": .ecommCat
            case "ecomm_prod": .ecommProd
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ecommCat: "ecomm_cat"
        case .ecommProd: "ecomm_prod"
        case .other(let value): value
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EcommerceCategorySegment.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "is": .`is`
            case "not": .not
            case "contains": .contains
            case "notcontain": .notcontain
            case "starts": .starts
            case "ends": .ends
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`is`: "is"
        case .not: "not"
        case .contains: "contains"
        case .notcontain: "notcontain"
        case .starts: "starts"
        case .ends: "ends"
        case .other(let value): value
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EcommerceCategorySegment {
    public enum Field: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ecommCat
        case ecommProd
        case other(String)
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EcommerceCategorySegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case not
        case contains
        case notcontain
        case starts
        case ends
        case other(String)
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EcommerceNumberSegment.Field {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ecomm_spent_avg": .ecommSpentAvg
            case "ecomm_orders": .ecommOrders
            case "ecomm_prod_all": .ecommProdAll
            case "ecomm_avg_ord": .ecommAvgOrd
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ecommSpentAvg: "ecomm_spent_avg"
        case .ecommOrders: "ecomm_orders"
        case .ecommProdAll: "ecomm_prod_all"
        case .ecommAvgOrd: "ecomm_avg_ord"
        case .other(let value): value
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EcommerceNumberSegment.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "is": .`is`
            case "not": .not
            case "greater": .greater
            case "less": .less
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`is`: "is"
        case .not: "not"
        case .greater: "greater"
        case .less: "less"
        case .other(let value): value
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EcommerceNumberSegment.Value {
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

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EcommerceNumberSegment {
    public enum Field: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ecommSpentAvg
        case ecommOrders
        case ecommProdAll
        case ecommAvgOrd
        case other(String)
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EcommerceNumberSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case not
        case greater
        case less
        case other(String)
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EcommerceNumberSegment {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EcommercePurchasedSegment.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "member": .member
            case "notmember": .notmember
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .member: "member"
        case .notmember: "notmember"
        case .other(let value): value
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EcommercePurchasedSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case member
        case notmember
        case other(String)
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EcommerceSpentSegment.Field {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ecomm_spent_one": .ecommSpentOne
            case "ecomm_spent_all": .ecommSpentAll
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ecommSpentOne: "ecomm_spent_one"
        case .ecommSpentAll: "ecomm_spent_all"
        case .other(let value): value
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EcommerceSpentSegment.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "greater": .greater
            case "less": .less
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .greater: "greater"
        case .less: "less"
        case .other(let value): value
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EcommerceSpentSegment.Value {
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

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EcommerceSpentSegment {
    public enum Field: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ecommSpentOne
        case ecommSpentAll
        case other(String)
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EcommerceSpentSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case greater
        case less
        case other(String)
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EcommerceSpentSegment {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EcommercePurchasedStoreSegment.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "is": .`is`
            case "not": .not
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`is`: "is"
        case .not: "not"
        case .other(let value): value
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EcommercePurchasedStoreSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case not
        case other(String)
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.GoalActivitySegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.GoalActivitySegment.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "is": .`is`
            case "goal_not": .goalNot
            case "contains": .contains
            case "goal_notcontain": .goalNotcontain
            case "starts": .starts
            case "ends": .ends
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`is`: "is"
        case .goalNot: "goal_not"
        case .contains: "contains"
        case .goalNotcontain: "goal_notcontain"
        case .starts: "starts"
        case .ends: "ends"
        case .other(let value): value
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.GoalActivitySegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case goal
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.GoalActivitySegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case goalNot
        case contains
        case goalNotcontain
        case starts
        case ends
        case other(String)
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.GoalTimestampSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.GoalTimestampSegment.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "greater": .greater
            case "less": .less
            case "is": .`is`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .greater: "greater"
        case .less: "less"
        case .`is`: "is"
        case .other(let value): value
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.GoalTimestampSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case goalLastVisited = "goal_last_visited"
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.GoalTimestampSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case greater
        case less
        case `is`
        case other(String)
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SimilarSubscribersSegmentMemberSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SimilarSubscribersSegmentMemberSegment.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fuzzy_is": .fuzzyIs
            case "fuzzy_not": .fuzzyNot
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fuzzyIs: "fuzzy_is"
        case .fuzzyNot: "fuzzy_not"
        case .other(let value): value
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SimilarSubscribersSegmentMemberSegment.Value {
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

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SimilarSubscribersSegmentMemberSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fuzzySegment = "fuzzy_segment"
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SimilarSubscribersSegmentMemberSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fuzzyIs
        case fuzzyNot
        case other(String)
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SimilarSubscribersSegmentMemberSegment {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.StaticSegmentMemberSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.StaticSegmentMemberSegment.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "static_is": .staticIs
            case "static_not": .staticNot
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .staticIs: "static_is"
        case .staticNot: "static_not"
        case .other(let value): value
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.StaticSegmentMemberSegment.Value {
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

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.StaticSegmentMemberSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case staticSegment = "static_segment"
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.StaticSegmentMemberSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case staticIs
        case staticNot
        case other(String)
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.StaticSegmentMemberSegment {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.LocationBasedSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.LocationBasedSegment.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ipgeocountry": .ipgeocountry
            case "ipgeonotcountry": .ipgeonotcountry
            case "ipgeostate": .ipgeostate
            case "ipgeonotstate": .ipgeonotstate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ipgeocountry: "ipgeocountry"
        case .ipgeonotcountry: "ipgeonotcountry"
        case .ipgeostate: "ipgeostate"
        case .ipgeonotstate: "ipgeonotstate"
        case .other(let value): value
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.LocationBasedSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ipgeo
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.LocationBasedSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ipgeocountry
        case ipgeonotcountry
        case ipgeostate
        case ipgeonotstate
        case other(String)
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.GeolocationSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.GeolocationSegment.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ipgeoin": .ipgeoin
            case "ipgeonotin": .ipgeonotin
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ipgeoin: "ipgeoin"
        case .ipgeonotin: "ipgeonotin"
        case .other(let value): value
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.GeolocationSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ipgeo
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.GeolocationSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ipgeoin
        case ipgeonotin
        case other(String)
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.UsZipCodeSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.UsZipCodeSegment.Op {
    public var description: String { rawValue }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.UsZipCodeSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ipgeo
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.UsZipCodeSegment {
    public enum Op: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ipgeoinzip
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.UnknownLocationBasedSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.UnknownLocationBasedSegment.Op {
    public var description: String { rawValue }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.UnknownLocationBasedSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ipgeo
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.UnknownLocationBasedSegment {
    public enum Op: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ipgeounknown
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.ZipCodeLocationBasedSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.ZipCodeLocationBasedSegment.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ipgeoiszip": .ipgeoiszip
            case "ipgeonotzip": .ipgeonotzip
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ipgeoiszip: "ipgeoiszip"
        case .ipgeonotzip: "ipgeonotzip"
        case .other(let value): value
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.ZipCodeLocationBasedSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ipgeo
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.ZipCodeLocationBasedSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ipgeoiszip
        case ipgeonotzip
        case other(String)
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesAgeSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesAgeSegment.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "is": .`is`
            case "not": .not
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`is`: "is"
        case .not: "not"
        case .other(let value): value
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesAgeSegment.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "18-24": ._1824
            case "25-34": ._2534
            case "35-54": ._3554
            case "55+": ._55
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._1824: "18-24"
        case ._2534: "25-34"
        case ._3554: "35-54"
        case ._55: "55+"
        case .other(let value): value
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesAgeSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case socialAge = "social_age"
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesAgeSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case not
        case other(String)
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesAgeSegment {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _1824
        case _2534
        case _3554
        case _55
        case other(String)
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesGenderSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesGenderSegment.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "is": .`is`
            case "not": .not
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`is`: "is"
        case .not: "not"
        case .other(let value): value
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesGenderSegment.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "male": .male
            case "female": .female
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .male: "male"
        case .female: "female"
        case .other(let value): value
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesGenderSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case socialGender = "social_gender"
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesGenderSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case not
        case other(String)
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesGenderSegment {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case male
        case female
        case other(String)
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesInfluenceSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesInfluenceSegment.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "is": .`is`
            case "not": .not
            case "greater": .greater
            case "less": .less
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`is`: "is"
        case .not: "not"
        case .greater: "greater"
        case .less: "less"
        case .other(let value): value
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesInfluenceSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case socialInfluence = "social_influence"
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesInfluenceSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case not
        case greater
        case less
        case other(String)
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkSegment.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "member": .member
            case "notmember": .notmember
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .member: "member"
        case .notmember: "notmember"
        case .other(let value): value
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkSegment.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "twitter": .twitter
            case "facebook": .facebook
            case "linkedin": .linkedin
            case "flickr": .flickr
            case "foursquare": .foursquare
            case "lastfm": .lastfm
            case "myspace": .myspace
            case "quora": .quora
            case "vimeo": .vimeo
            case "yelp": .yelp
            case "youtube": .youtube
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .twitter: "twitter"
        case .facebook: "facebook"
        case .linkedin: "linkedin"
        case .flickr: "flickr"
        case .foursquare: "foursquare"
        case .lastfm: "lastfm"
        case .myspace: "myspace"
        case .quora: "quora"
        case .vimeo: "vimeo"
        case .yelp: "yelp"
        case .youtube: "youtube"
        case .other(let value): value
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case socialNetwork = "social_network"
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case member
        case notmember
        case other(String)
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkSegment {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case twitter
        case facebook
        case linkedin
        case flickr
        case foursquare
        case lastfm
        case myspace
        case quora
        case vimeo
        case yelp
        case youtube
        case other(String)
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkFollowSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkFollowSegment.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "follow": .follow
            case "notfollow": .notfollow
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .follow: "follow"
        case .notfollow: "notfollow"
        case .other(let value): value
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkFollowSegment.Value {
    public var description: String { rawValue }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkFollowSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case socialNetwork = "social_network"
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkFollowSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case follow
        case notfollow
        case other(String)
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkFollowSegment {
    public enum Value: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case twitterFollow = "twitter_follow"
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.AddressMergeFieldSegment.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contains": .contains
            case "notcontain": .notcontain
            case "blank": .blank
            case "blank_not": .blankNot
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contains: "contains"
        case .notcontain: "notcontain"
        case .blank: "blank"
        case .blankNot: "blank_not"
        case .other(let value): value
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.AddressMergeFieldSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contains
        case notcontain
        case blank
        case blankNot
        case other(String)
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.AddressZipMergeFieldSegment.Op {
    public var description: String { rawValue }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.AddressZipMergeFieldSegment {
    public enum Op: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case geoin
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.BirthdayMergeFieldSegment.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "is": .`is`
            case "not": .not
            case "blank": .blank
            case "blank_not": .blankNot
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`is`: "is"
        case .not: "not"
        case .blank: "blank"
        case .blankNot: "blank_not"
        case .other(let value): value
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.BirthdayMergeFieldSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case not
        case blank
        case blankNot
        case other(String)
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.DateMergeFieldSegment.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "is": .`is`
            case "not": .not
            case "less": .less
            case "blank": .blank
            case "blank_not": .blankNot
            case "greater": .greater
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`is`: "is"
        case .not: "not"
        case .less: "less"
        case .blank: "blank"
        case .blankNot: "blank_not"
        case .greater: "greater"
        case .other(let value): value
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.DateMergeFieldSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case not
        case less
        case blank
        case blankNot
        case greater
        case other(String)
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.DropdownRadioMergeFieldSegment.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "is": .`is`
            case "not": .not
            case "blank": .blank
            case "blank_not": .blankNot
            case "notcontain": .notcontain
            case "contains": .contains
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`is`: "is"
        case .not: "not"
        case .blank: "blank"
        case .blankNot: "blank_not"
        case .notcontain: "notcontain"
        case .contains: "contains"
        case .other(let value): value
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.DropdownRadioMergeFieldSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case not
        case blank
        case blankNot
        case notcontain
        case contains
        case other(String)
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.TextOrNumberMergeFieldSegment.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "is": .`is`
            case "not": .not
            case "contains": .contains
            case "notcontain": .notcontain
            case "starts": .starts
            case "ends": .ends
            case "greater": .greater
            case "less": .less
            case "blank": .blank
            case "blank_not": .blankNot
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`is`: "is"
        case .not: "not"
        case .contains: "contains"
        case .notcontain: "notcontain"
        case .starts: "starts"
        case .ends: "ends"
        case .greater: "greater"
        case .less: "less"
        case .blank: "blank"
        case .blankNot: "blank_not"
        case .other(let value): value
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.TextOrNumberMergeFieldSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case not
        case contains
        case notcontain
        case starts
        case ends
        case greater
        case less
        case blank
        case blankNot
        case other(String)
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EmailSegment.Field {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "merge0": .merge0
            case "EMAIL": .email
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .merge0: "merge0"
        case .email: "EMAIL"
        case .other(let value): value
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EmailSegment.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "is": .`is`
            case "not": .not
            case "contains": .contains
            case "notcontain": .notcontain
            case "starts": .starts
            case "ends": .ends
            case "greater": .greater
            case "less": .less
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`is`: "is"
        case .not: "not"
        case .contains: "contains"
        case .notcontain: "notcontain"
        case .starts: "starts"
        case .ends: "ends"
        case .greater: "greater"
        case .less: "less"
        case .other(let value): value
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EmailSegment {
    public enum Field: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case merge0
        case email
        case other(String)
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EmailSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case not
        case contains
        case notcontain
        case starts
        case ends
        case greater
        case less
        case other(String)
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.PredictedGenderSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.PredictedGenderSegment.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "is": .`is`
            case "not": .not
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`is`: "is"
        case .not: "not"
        case .other(let value): value
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.PredictedGenderSegment.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "male": .male
            case "female": .female
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .male: "male"
        case .female: "female"
        case .other(let value): value
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.PredictedGenderSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case predictedGender = "predicted_gender"
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.PredictedGenderSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case not
        case other(String)
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.PredictedGenderSegment {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case male
        case female
        case other(String)
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.PredictedAgeSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.PredictedAgeSegment.Op {
    public var description: String { rawValue }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.PredictedAgeSegment.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "18-24": ._1824
            case "25-34": ._2534
            case "35-44": ._3544
            case "45-54": ._4554
            case "55-64": ._5564
            case "65+": ._65
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._1824: "18-24"
        case ._2534: "25-34"
        case ._3544: "35-44"
        case ._4554: "45-54"
        case ._5564: "55-64"
        case ._65: "65+"
        case .other(let value): value
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.PredictedAgeSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case predictedAgeRange = "predicted_age_range"
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.PredictedAgeSegment {
    public enum Op: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `is`
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.PredictedAgeSegment {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _1824
        case _2534
        case _3544
        case _4554
        case _5564
        case _65
        case other(String)
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions {
    public static var coder: Mailchimp.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["field"] == .string("ipgeo") && json["op"] == .string("ipgeoinzip") {
                    return .usZipCodeSegment(try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.UsZipCodeSegment.coder.parse(json: json))
                }
                if json.isObject && json["condition_type"] == .string("SignupSource") && json["field"] == .string("source") {
                    return .signupSourceSegment(try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SignupSourceSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("social_network") && json["value"] == .string("twitter_follow") {
                    return .socialProfilesSocialNetworkFollowSegment(try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkFollowSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("predicted_age_range") && json["op"] == .string("is") {
                    return .predictedAgeSegment(try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.PredictedAgeSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("ipgeo") && json["op"] == .string("ipgeounknown") {
                    return .unknownLocationBasedSegment(try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.UnknownLocationBasedSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("ipgeo") {
                    do throws(JSON.Error) {
                        return .geolocationSegment(try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.GeolocationSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["op"] == .string("geoin") {
                    return .addressZipMergeFieldSegment(try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.AddressZipMergeFieldSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("automation") {
                    return .automationSegment(try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.AutomationSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("poll") {
                    return .pollActivitySegment(try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.PollActivitySegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("conversation") {
                    return .conversationSegment(try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.ConversationSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("email_client") {
                    return .emailClientSegment(try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EmailClientSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("language") { return .languageSegment(try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.LanguageSegment.coder.parse(json: json)) }
                if json.isObject && json["field"] == .string("rating") {
                    return .memberRatingSegment(try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.MemberRatingSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("survey_monkey") {
                    return .surveyMonkeySegment(try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SurveyMonkeySegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("goal") {
                    return .goalActivitySegment(try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.GoalActivitySegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("goal_last_visited") {
                    return .goalTimestampSegment(try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.GoalTimestampSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("fuzzy_segment") {
                    return .similarSubscribersSegmentMemberSegment(try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SimilarSubscribersSegmentMemberSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("static_segment") {
                    return .staticSegmentMemberSegment(try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.StaticSegmentMemberSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("ipgeo") {
                    do throws(JSON.Error) {
                        return .locationBasedSegment(try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.LocationBasedSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["field"] == .string("ipgeo") {
                    return .zipCodeLocationBasedSegment(try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.ZipCodeLocationBasedSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("social_age") {
                    return .socialProfilesAgeSegment(try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesAgeSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("social_gender") {
                    return .socialProfilesGenderSegment(try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesGenderSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("social_influence") {
                    return .socialProfilesInfluenceSegment(try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesInfluenceSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("social_network") {
                    return .socialProfilesSocialNetworkSegment(try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("predicted_gender") {
                    return .predictedGenderSegment(try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.PredictedGenderSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("gmonkey") { return .vipSegment(try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.VipSegment.coder.parse(json: json)) }
                if json.isObject && Mailchimp.has(json, ["field", "op", "value"]) {
                    do throws(JSON.Error) {
                        return .dateSegment(try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.DateSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Mailchimp.has(json, ["field", "op", "value"]) {
                    return .ecommerceNumberSegment(try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EcommerceNumberSegment.coder.parse(json: json))
                }
                if json.isObject && Mailchimp.has(json, ["field", "op"]) {
                    do throws(JSON.Error) {
                        return .addressMergeFieldSegment(try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.AddressMergeFieldSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Mailchimp.has(json, ["field", "op"]) {
                    do throws(JSON.Error) {
                        return .birthdayMergeFieldSegment(try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.BirthdayMergeFieldSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Mailchimp.has(json, ["field", "op"]) {
                    do throws(JSON.Error) {
                        return .dateMergeFieldSegment(try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.DateMergeFieldSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Mailchimp.has(json, ["field", "op"]) {
                    do throws(JSON.Error) {
                        return .dropdownRadioMergeFieldSegment(try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.DropdownRadioMergeFieldSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Mailchimp.has(json, ["field", "op"]) {
                    do throws(JSON.Error) {
                        return .textOrNumberMergeFieldSegment(try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.TextOrNumberMergeFieldSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Mailchimp.has(json, ["field", "op"]) { return .emailSegment(try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EmailSegment.coder.parse(json: json)) }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .aimSegment(try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.AimSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .interestsSegment(try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.InterestsSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .ecommerceCategorySegment(try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EcommerceCategorySegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .ecommercePurchasedSegment(try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EcommercePurchasedSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .ecommerceSpentSegment(try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EcommerceSpentSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .ecommercePurchasedStoreSegment(try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EcommercePurchasedStoreSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .newSubscribersPrebuiltSegment(try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.NewSubscribersPrebuiltSegment.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .aimSegment(let value): try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.AimSegment.coder.json(value)
                case .automationSegment(let value): try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.AutomationSegment.coder.json(value)
                case .pollActivitySegment(let value): try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.PollActivitySegment.coder.json(value)
                case .conversationSegment(let value): try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.ConversationSegment.coder.json(value)
                case .dateSegment(let value): try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.DateSegment.coder.json(value)
                case .emailClientSegment(let value): try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EmailClientSegment.coder.json(value)
                case .languageSegment(let value): try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.LanguageSegment.coder.json(value)
                case .memberRatingSegment(let value): try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.MemberRatingSegment.coder.json(value)
                case .signupSourceSegment(let value): try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SignupSourceSegment.coder.json(value)
                case .surveyMonkeySegment(let value): try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SurveyMonkeySegment.coder.json(value)
                case .vipSegment(let value): try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.VipSegment.coder.json(value)
                case .interestsSegment(let value): try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.InterestsSegment.coder.json(value)
                case .ecommerceCategorySegment(let value): try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EcommerceCategorySegment.coder.json(value)
                case .ecommerceNumberSegment(let value): try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EcommerceNumberSegment.coder.json(value)
                case .ecommercePurchasedSegment(let value): try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EcommercePurchasedSegment.coder.json(value)
                case .ecommerceSpentSegment(let value): try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EcommerceSpentSegment.coder.json(value)
                case .ecommercePurchasedStoreSegment(let value): try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EcommercePurchasedStoreSegment.coder.json(value)
                case .goalActivitySegment(let value): try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.GoalActivitySegment.coder.json(value)
                case .goalTimestampSegment(let value): try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.GoalTimestampSegment.coder.json(value)
                case .similarSubscribersSegmentMemberSegment(let value): try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SimilarSubscribersSegmentMemberSegment.coder.json(value)
                case .staticSegmentMemberSegment(let value): try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.StaticSegmentMemberSegment.coder.json(value)
                case .locationBasedSegment(let value): try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.LocationBasedSegment.coder.json(value)
                case .geolocationSegment(let value): try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.GeolocationSegment.coder.json(value)
                case .usZipCodeSegment(let value): try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.UsZipCodeSegment.coder.json(value)
                case .unknownLocationBasedSegment(let value): try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.UnknownLocationBasedSegment.coder.json(value)
                case .zipCodeLocationBasedSegment(let value): try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.ZipCodeLocationBasedSegment.coder.json(value)
                case .socialProfilesAgeSegment(let value): try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesAgeSegment.coder.json(value)
                case .socialProfilesGenderSegment(let value): try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesGenderSegment.coder.json(value)
                case .socialProfilesInfluenceSegment(let value): try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesInfluenceSegment.coder.json(value)
                case .socialProfilesSocialNetworkSegment(let value): try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkSegment.coder.json(value)
                case .socialProfilesSocialNetworkFollowSegment(let value): try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkFollowSegment.coder.json(value)
                case .addressMergeFieldSegment(let value): try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.AddressMergeFieldSegment.coder.json(value)
                case .addressZipMergeFieldSegment(let value): try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.AddressZipMergeFieldSegment.coder.json(value)
                case .birthdayMergeFieldSegment(let value): try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.BirthdayMergeFieldSegment.coder.json(value)
                case .dateMergeFieldSegment(let value): try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.DateMergeFieldSegment.coder.json(value)
                case .dropdownRadioMergeFieldSegment(let value): try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.DropdownRadioMergeFieldSegment.coder.json(value)
                case .textOrNumberMergeFieldSegment(let value): try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.TextOrNumberMergeFieldSegment.coder.json(value)
                case .emailSegment(let value): try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EmailSegment.coder.json(value)
                case .predictedGenderSegment(let value): try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.PredictedGenderSegment.coder.json(value)
                case .predictedAgeSegment(let value): try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.PredictedAgeSegment.coder.json(value)
                case .newSubscribersPrebuiltSegment(let value): try Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.NewSubscribersPrebuiltSegment.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AimSegment: Hashable, Sendable, JSON.Coded {
        public var conditionType: String?
        public var field: String?
        public var op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.AimSegment.Op?
        public var value: String?

        public init(conditionType: String? = nil, field: String? = nil, op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.AimSegment.Op? = nil, value: String? = nil) {
            self.conditionType = conditionType
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.AutomationSegment.Field
        public var op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.AutomationSegment.Op
        public var value: String
        public var conditionType: String?

        public init(op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.AutomationSegment.Op, value: String, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .automation
        }

        private init(
            field: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.AutomationSegment.Field,
            op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.AutomationSegment.Op,
            value: String,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PollActivitySegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.PollActivitySegment.Field
        public var op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.PollActivitySegment.Op
        public var value: Double
        public var conditionType: String?

        public init(op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.PollActivitySegment.Op, value: Double, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .poll
        }

        private init(
            field: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.PollActivitySegment.Field,
            op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.PollActivitySegment.Op,
            value: Double,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.ConversationSegment.Field
        public var op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.ConversationSegment.Op
        public var value: String
        public var conditionType: String?

        public init(op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.ConversationSegment.Op, value: String, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .conversation
        }

        private init(
            field: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.ConversationSegment.Field,
            op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.ConversationSegment.Op,
            value: String,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DateSegment: Hashable, Sendable, JSON.Coded {
        public var field: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.DateSegment.Field
        public var op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.DateSegment.Op
        public var value: String
        public var conditionType: String?
        public var extra: String?

        public init(
            field: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.DateSegment.Field,
            op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.DateSegment.Op,
            value: String,
            conditionType: String? = nil,
            extra: String? = nil
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.extra = extra
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailClientSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EmailClientSegment.Field
        public var op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EmailClientSegment.Op
        public var value: String
        public var conditionType: String?

        public init(op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EmailClientSegment.Op, value: String, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .emailClient
        }

        private init(
            field: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EmailClientSegment.Field,
            op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EmailClientSegment.Op,
            value: String,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LanguageSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.LanguageSegment.Field
        public var op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.LanguageSegment.Op
        public var value: String
        public var conditionType: String?

        public init(op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.LanguageSegment.Op, value: String, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .language
        }

        private init(
            field: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.LanguageSegment.Field,
            op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.LanguageSegment.Op,
            value: String,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MemberRatingSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.MemberRatingSegment.Field
        public var op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.MemberRatingSegment.Op
        public var value: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.MemberRatingSegment.Value
        public var conditionType: String?

        public init(
            op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.MemberRatingSegment.Op,
            value: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.MemberRatingSegment.Value,
            conditionType: String? = nil
        ) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .rating
        }

        private init(
            field: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.MemberRatingSegment.Field,
            op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.MemberRatingSegment.Op,
            value: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.MemberRatingSegment.Value,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignupSourceSegment: Hashable, Sendable, JSON.Coded {
        public let conditionType: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SignupSourceSegment.ConditionType
        public let field: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SignupSourceSegment.Field
        public var op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SignupSourceSegment.Op
        public var value: String?

        public init(op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SignupSourceSegment.Op, value: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = .signupSource
            self.field = .source
        }

        private init(
            conditionType: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SignupSourceSegment.ConditionType,
            field: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SignupSourceSegment.Field,
            op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SignupSourceSegment.Op,
            value: String?
        ) {
            self.conditionType = conditionType
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SurveyMonkeySegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SurveyMonkeySegment.Field
        public var op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SurveyMonkeySegment.Op
        public var value: String
        public var conditionType: String?

        public init(op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SurveyMonkeySegment.Op, value: String, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .surveyMonkey
        }

        private init(
            field: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SurveyMonkeySegment.Field,
            op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SurveyMonkeySegment.Op,
            value: String,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VipSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.VipSegment.Field
        public var op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.VipSegment.Op
        public var conditionType: String?

        public init(op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.VipSegment.Op, conditionType: String? = nil) {
            self.op = op
            self.conditionType = conditionType
            self.field = .gmonkey
        }

        private init(field: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.VipSegment.Field, op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.VipSegment.Op, conditionType: String?) {
            self.field = field
            self.op = op
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InterestsSegment: Hashable, Sendable, JSON.Coded {
        public var conditionType: String?
        public var field: String?
        public var op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.InterestsSegment.Op?
        public var value: [String]?

        public init(conditionType: String? = nil, field: String? = nil, op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.InterestsSegment.Op? = nil, value: [String]? = nil) {
            self.conditionType = conditionType
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EcommerceCategorySegment: Hashable, Sendable, JSON.Coded {
        public var conditionType: String?
        public var field: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EcommerceCategorySegment.Field?
        public var op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EcommerceCategorySegment.Op?
        public var value: String?

        public init(
            conditionType: String? = nil,
            field: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EcommerceCategorySegment.Field? = nil,
            op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EcommerceCategorySegment.Op? = nil,
            value: String? = nil
        ) {
            self.conditionType = conditionType
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EcommerceNumberSegment: Hashable, Sendable, JSON.Coded {
        public var field: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EcommerceNumberSegment.Field
        public var op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EcommerceNumberSegment.Op
        public var value: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EcommerceNumberSegment.Value
        public var conditionType: String?

        public init(
            field: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EcommerceNumberSegment.Field,
            op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EcommerceNumberSegment.Op,
            value: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EcommerceNumberSegment.Value,
            conditionType: String? = nil
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EcommercePurchasedSegment: Hashable, Sendable, JSON.Coded {
        public var conditionType: String?
        public var field: String?
        public var op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EcommercePurchasedSegment.Op?

        public init(conditionType: String? = nil, field: String? = nil, op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EcommercePurchasedSegment.Op? = nil) {
            self.conditionType = conditionType
            self.field = field
            self.op = op
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EcommerceSpentSegment: Hashable, Sendable, JSON.Coded {
        public var conditionType: String?
        public var field: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EcommerceSpentSegment.Field?
        public var op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EcommerceSpentSegment.Op?
        public var value: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EcommerceSpentSegment.Value?

        public init(
            conditionType: String? = nil,
            field: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EcommerceSpentSegment.Field? = nil,
            op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EcommerceSpentSegment.Op? = nil,
            value: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EcommerceSpentSegment.Value? = nil
        ) {
            self.conditionType = conditionType
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EcommercePurchasedStoreSegment: Hashable, Sendable, JSON.Coded {
        public var conditionType: String?
        public var field: String?
        public var op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EcommercePurchasedStoreSegment.Op?
        public var value: String?

        public init(conditionType: String? = nil, field: String? = nil, op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EcommercePurchasedStoreSegment.Op? = nil, value: String? = nil) {
            self.conditionType = conditionType
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoalActivitySegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.GoalActivitySegment.Field
        public var op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.GoalActivitySegment.Op
        public var value: String
        public var conditionType: String?

        public init(op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.GoalActivitySegment.Op, value: String, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .goal
        }

        private init(
            field: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.GoalActivitySegment.Field,
            op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.GoalActivitySegment.Op,
            value: String,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoalTimestampSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.GoalTimestampSegment.Field
        public var op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.GoalTimestampSegment.Op
        public var value: String
        public var conditionType: String?

        public init(op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.GoalTimestampSegment.Op, value: String, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .goalLastVisited
        }

        private init(
            field: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.GoalTimestampSegment.Field,
            op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.GoalTimestampSegment.Op,
            value: String,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SimilarSubscribersSegmentMemberSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SimilarSubscribersSegmentMemberSegment.Field
        public var op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SimilarSubscribersSegmentMemberSegment.Op
        public var value: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SimilarSubscribersSegmentMemberSegment.Value
        public var conditionType: String?

        public init(
            op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SimilarSubscribersSegmentMemberSegment.Op,
            value: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SimilarSubscribersSegmentMemberSegment.Value,
            conditionType: String? = nil
        ) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .fuzzySegment
        }

        private init(
            field: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SimilarSubscribersSegmentMemberSegment.Field,
            op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SimilarSubscribersSegmentMemberSegment.Op,
            value: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SimilarSubscribersSegmentMemberSegment.Value,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StaticSegmentMemberSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.StaticSegmentMemberSegment.Field
        public var op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.StaticSegmentMemberSegment.Op
        public var value: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.StaticSegmentMemberSegment.Value
        public var conditionType: String?

        public init(
            op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.StaticSegmentMemberSegment.Op,
            value: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.StaticSegmentMemberSegment.Value,
            conditionType: String? = nil
        ) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .staticSegment
        }

        private init(
            field: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.StaticSegmentMemberSegment.Field,
            op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.StaticSegmentMemberSegment.Op,
            value: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.StaticSegmentMemberSegment.Value,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LocationBasedSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.LocationBasedSegment.Field
        public var op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.LocationBasedSegment.Op
        public var value: String
        public var conditionType: String?

        public init(op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.LocationBasedSegment.Op, value: String, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .ipgeo
        }

        private init(
            field: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.LocationBasedSegment.Field,
            op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.LocationBasedSegment.Op,
            value: String,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GeolocationSegment: Hashable, Sendable, JSON.Coded {
        public var addr: String
        public let field: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.GeolocationSegment.Field
        public var lat: String
        public var lng: String
        public var op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.GeolocationSegment.Op
        public var value: Int64
        public var conditionType: String?

        public init(addr: String, lat: String, lng: String, op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.GeolocationSegment.Op, value: Int64, conditionType: String? = nil) {
            self.addr = addr
            self.lat = lat
            self.lng = lng
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .ipgeo
        }

        private init(
            addr: String,
            field: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.GeolocationSegment.Field,
            lat: String,
            lng: String,
            op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.GeolocationSegment.Op,
            value: Int64,
            conditionType: String?
        ) {
            self.addr = addr
            self.field = field
            self.lat = lat
            self.lng = lng
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsZipCodeSegment: Hashable, Sendable, JSON.Coded {
        public var extra: Int64
        public let field: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.UsZipCodeSegment.Field
        public let op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.UsZipCodeSegment.Op
        public var value: Int64
        public var conditionType: String?

        public init(extra: Int64, value: Int64, conditionType: String? = nil) {
            self.extra = extra
            self.value = value
            self.conditionType = conditionType
            self.field = .ipgeo
            self.op = .ipgeoinzip
        }

        private init(
            extra: Int64,
            field: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.UsZipCodeSegment.Field,
            op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.UsZipCodeSegment.Op,
            value: Int64,
            conditionType: String?
        ) {
            self.extra = extra
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnknownLocationBasedSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.UnknownLocationBasedSegment.Field
        public let op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.UnknownLocationBasedSegment.Op
        public var conditionType: String?

        public init(conditionType: String? = nil) {
            self.conditionType = conditionType
            self.field = .ipgeo
            self.op = .ipgeounknown
        }

        private init(
            field: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.UnknownLocationBasedSegment.Field,
            op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.UnknownLocationBasedSegment.Op,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZipCodeLocationBasedSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.ZipCodeLocationBasedSegment.Field
        public var op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.ZipCodeLocationBasedSegment.Op
        public var value: Int64
        public var conditionType: String?

        public init(op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.ZipCodeLocationBasedSegment.Op, value: Int64, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .ipgeo
        }

        private init(
            field: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.ZipCodeLocationBasedSegment.Field,
            op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.ZipCodeLocationBasedSegment.Op,
            value: Int64,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SocialProfilesAgeSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesAgeSegment.Field
        public var op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesAgeSegment.Op
        public var value: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesAgeSegment.Value
        public var conditionType: String?

        public init(
            op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesAgeSegment.Op,
            value: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesAgeSegment.Value,
            conditionType: String? = nil
        ) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .socialAge
        }

        private init(
            field: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesAgeSegment.Field,
            op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesAgeSegment.Op,
            value: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesAgeSegment.Value,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SocialProfilesGenderSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesGenderSegment.Field
        public var op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesGenderSegment.Op
        public var value: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesGenderSegment.Value
        public var conditionType: String?

        public init(
            op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesGenderSegment.Op,
            value: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesGenderSegment.Value,
            conditionType: String? = nil
        ) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .socialGender
        }

        private init(
            field: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesGenderSegment.Field,
            op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesGenderSegment.Op,
            value: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesGenderSegment.Value,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SocialProfilesInfluenceSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesInfluenceSegment.Field
        public var op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesInfluenceSegment.Op
        public var value: Double
        public var conditionType: String?

        public init(op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesInfluenceSegment.Op, value: Double, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .socialInfluence
        }

        private init(
            field: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesInfluenceSegment.Field,
            op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesInfluenceSegment.Op,
            value: Double,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SocialProfilesSocialNetworkSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkSegment.Field
        public var op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkSegment.Op
        public var value: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkSegment.Value
        public var conditionType: String?

        public init(
            op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkSegment.Op,
            value: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkSegment.Value,
            conditionType: String? = nil
        ) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .socialNetwork
        }

        private init(
            field: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkSegment.Field,
            op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkSegment.Op,
            value: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkSegment.Value,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SocialProfilesSocialNetworkFollowSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkFollowSegment.Field
        public var op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkFollowSegment.Op
        public let value: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkFollowSegment.Value
        public var conditionType: String?

        public init(op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkFollowSegment.Op, conditionType: String? = nil) {
            self.op = op
            self.conditionType = conditionType
            self.field = .socialNetwork
            self.value = .twitterFollow
        }

        private init(
            field: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkFollowSegment.Field,
            op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkFollowSegment.Op,
            value: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkFollowSegment.Value,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddressMergeFieldSegment: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.AddressMergeFieldSegment.Op
        public var conditionType: String?
        public var value: String?

        public init(field: String, op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.AddressMergeFieldSegment.Op, conditionType: String? = nil, value: String? = nil) {
            self.field = field
            self.op = op
            self.conditionType = conditionType
            self.value = value
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddressZipMergeFieldSegment: Hashable, Sendable, JSON.Coded {
        public var extra: String
        public var field: String
        public let op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.AddressZipMergeFieldSegment.Op
        public var value: String
        public var conditionType: String?

        public init(extra: String, field: String, value: String, conditionType: String? = nil) {
            self.extra = extra
            self.field = field
            self.value = value
            self.conditionType = conditionType
            self.op = .geoin
        }

        private init(extra: String, field: String, op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.AddressZipMergeFieldSegment.Op, value: String, conditionType: String?) {
            self.extra = extra
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BirthdayMergeFieldSegment: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.BirthdayMergeFieldSegment.Op
        public var conditionType: String?
        public var value: String?

        public init(field: String, op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.BirthdayMergeFieldSegment.Op, conditionType: String? = nil, value: String? = nil) {
            self.field = field
            self.op = op
            self.conditionType = conditionType
            self.value = value
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DateMergeFieldSegment: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.DateMergeFieldSegment.Op
        public var conditionType: String?
        public var value: String?

        public init(field: String, op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.DateMergeFieldSegment.Op, conditionType: String? = nil, value: String? = nil) {
            self.field = field
            self.op = op
            self.conditionType = conditionType
            self.value = value
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DropdownRadioMergeFieldSegment: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.DropdownRadioMergeFieldSegment.Op
        public var conditionType: String?
        public var value: String?

        public init(field: String, op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.DropdownRadioMergeFieldSegment.Op, conditionType: String? = nil, value: String? = nil) {
            self.field = field
            self.op = op
            self.conditionType = conditionType
            self.value = value
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextOrNumberMergeFieldSegment: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.TextOrNumberMergeFieldSegment.Op
        public var conditionType: String?
        public var value: String?

        public init(field: String, op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.TextOrNumberMergeFieldSegment.Op, conditionType: String? = nil, value: String? = nil) {
            self.field = field
            self.op = op
            self.conditionType = conditionType
            self.value = value
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSegment: Hashable, Sendable, JSON.Coded {
        public var field: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EmailSegment.Field
        public var op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EmailSegment.Op
        public var conditionType: String?
        public var value: String?

        public init(
            field: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EmailSegment.Field,
            op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EmailSegment.Op,
            conditionType: String? = nil,
            value: String? = nil
        ) {
            self.field = field
            self.op = op
            self.conditionType = conditionType
            self.value = value
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PredictedGenderSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.PredictedGenderSegment.Field
        public var op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.PredictedGenderSegment.Op
        public var value: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.PredictedGenderSegment.Value
        public var conditionType: String?

        public init(
            op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.PredictedGenderSegment.Op,
            value: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.PredictedGenderSegment.Value,
            conditionType: String? = nil
        ) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .predictedGender
        }

        private init(
            field: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.PredictedGenderSegment.Field,
            op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.PredictedGenderSegment.Op,
            value: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.PredictedGenderSegment.Value,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PredictedAgeSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.PredictedAgeSegment.Field
        public let op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.PredictedAgeSegment.Op
        public var value: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.PredictedAgeSegment.Value
        public var conditionType: String?

        public init(value: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.PredictedAgeSegment.Value, conditionType: String? = nil) {
            self.value = value
            self.conditionType = conditionType
            self.field = .predictedAgeRange
            self.op = .`is`
        }

        private init(
            field: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.PredictedAgeSegment.Field,
            op: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.PredictedAgeSegment.Op,
            value: Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.PredictedAgeSegment.Value,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NewSubscribersPrebuiltSegment: Hashable, Sendable, JSON.Coded {
        public var conditionType: String?
        public var field: String?
        public var op: String?
        public var value: String?

        public init(conditionType: String? = nil, field: String? = nil, op: String? = nil, value: String? = nil) {
            self.conditionType = conditionType
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.Match {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "any": .any
            case "all": .all
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .any: "any"
        case .all: "all"
        case .other(let value): value
        }
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts.SavedSegmentId {
    public static var coder: Mailchimp.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts {
    public enum Conditions: Hashable, Sendable, JSON.Coded {
        indirect case aimSegment(Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.AimSegment)
        indirect case automationSegment(Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.AutomationSegment)
        indirect case pollActivitySegment(Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.PollActivitySegment)
        indirect case conversationSegment(Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.ConversationSegment)
        indirect case dateSegment(Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.DateSegment)
        indirect case emailClientSegment(Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EmailClientSegment)
        indirect case languageSegment(Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.LanguageSegment)
        indirect case memberRatingSegment(Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.MemberRatingSegment)
        indirect case signupSourceSegment(Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SignupSourceSegment)
        indirect case surveyMonkeySegment(Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SurveyMonkeySegment)
        indirect case vipSegment(Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.VipSegment)
        indirect case interestsSegment(Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.InterestsSegment)
        indirect case ecommerceCategorySegment(Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EcommerceCategorySegment)
        indirect case ecommerceNumberSegment(Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EcommerceNumberSegment)
        indirect case ecommercePurchasedSegment(Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EcommercePurchasedSegment)
        indirect case ecommerceSpentSegment(Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EcommerceSpentSegment)
        indirect case ecommercePurchasedStoreSegment(Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EcommercePurchasedStoreSegment)
        indirect case goalActivitySegment(Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.GoalActivitySegment)
        indirect case goalTimestampSegment(Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.GoalTimestampSegment)
        indirect case similarSubscribersSegmentMemberSegment(Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SimilarSubscribersSegmentMemberSegment)
        indirect case staticSegmentMemberSegment(Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.StaticSegmentMemberSegment)
        indirect case locationBasedSegment(Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.LocationBasedSegment)
        indirect case geolocationSegment(Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.GeolocationSegment)
        indirect case usZipCodeSegment(Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.UsZipCodeSegment)
        indirect case unknownLocationBasedSegment(Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.UnknownLocationBasedSegment)
        indirect case zipCodeLocationBasedSegment(Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.ZipCodeLocationBasedSegment)
        indirect case socialProfilesAgeSegment(Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesAgeSegment)
        indirect case socialProfilesGenderSegment(Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesGenderSegment)
        indirect case socialProfilesInfluenceSegment(Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesInfluenceSegment)
        indirect case socialProfilesSocialNetworkSegment(Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkSegment)
        indirect case socialProfilesSocialNetworkFollowSegment(Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkFollowSegment)
        indirect case addressMergeFieldSegment(Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.AddressMergeFieldSegment)
        indirect case addressZipMergeFieldSegment(Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.AddressZipMergeFieldSegment)
        indirect case birthdayMergeFieldSegment(Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.BirthdayMergeFieldSegment)
        indirect case dateMergeFieldSegment(Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.DateMergeFieldSegment)
        indirect case dropdownRadioMergeFieldSegment(Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.DropdownRadioMergeFieldSegment)
        indirect case textOrNumberMergeFieldSegment(Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.TextOrNumberMergeFieldSegment)
        indirect case emailSegment(Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.EmailSegment)
        indirect case predictedGenderSegment(Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.PredictedGenderSegment)
        indirect case predictedAgeSegment(Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.PredictedAgeSegment)
        indirect case newSubscribersPrebuiltSegment(Mailchimp.Campaign.Recipients.SegmentOpts.Conditions.NewSubscribersPrebuiltSegment)
        case other(JSON)
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts {
    public enum Match: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case any
        case all
        case other(String)
    }
}

extension Mailchimp.Campaign.Recipients.SegmentOpts {
    public enum SavedSegmentId: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case text(String)
        case other(JSON)
    }
}

extension Mailchimp.Campaign.Recipients.Segments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Excluded: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var type: String?

        public init(id: String? = nil, name: String? = nil, type: String? = nil) {
            self.id = id
            self.name = name
            self.type = type
        }
    }
}

extension Mailchimp.Campaign.Recipients.Segments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Targets: Hashable, Sendable, JSON.Coded {
        public var definition: [String: JSON]?
        public var id: String?
        public var name: String?
        public var type: String?

        public init(definition: [String: JSON]? = nil, id: String? = nil, name: String? = nil, type: String? = nil) {
            self.definition = definition
            self.id = id
            self.name = name
            self.type = type
        }
    }
}

extension Mailchimp.Campaign.Recipients {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SegmentOpts: Hashable, Sendable, JSON.Coded {
        public var conditions: [Mailchimp.Campaign.Recipients.SegmentOpts.Conditions]?
        public var match: Mailchimp.Campaign.Recipients.SegmentOpts.Match?
        public var prebuiltSegmentId: String?
        public var savedSegmentId: Mailchimp.Campaign.Recipients.SegmentOpts.SavedSegmentId?

        public init(
            conditions: [Mailchimp.Campaign.Recipients.SegmentOpts.Conditions]? = nil,
            match: Mailchimp.Campaign.Recipients.SegmentOpts.Match? = nil,
            prebuiltSegmentId: String? = nil,
            savedSegmentId: Mailchimp.Campaign.Recipients.SegmentOpts.SavedSegmentId? = nil
        ) {
            self.conditions = conditions
            self.match = match
            self.prebuiltSegmentId = prebuiltSegmentId
            self.savedSegmentId = savedSegmentId
        }
    }
}

extension Mailchimp.Campaign.Recipients {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Segments: Hashable, Sendable, JSON.Coded {
        public var excluded: [Mailchimp.Campaign.Recipients.Segments.Excluded]?
        public var targets: [Mailchimp.Campaign.Recipients.Segments.Targets]?

        public init(excluded: [Mailchimp.Campaign.Recipients.Segments.Excluded]? = nil, targets: [Mailchimp.Campaign.Recipients.Segments.Targets]? = nil) {
            self.excluded = excluded
            self.targets = targets
        }
    }
}

extension Mailchimp.Campaign.ReportSummary {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ecommerce: Hashable, Sendable, JSON.Coded {
        public var totalOrders: Int64?
        public var totalRevenue: Double?
        public var totalSpent: Double?

        public init(totalOrders: Int64? = nil, totalRevenue: Double? = nil, totalSpent: Double? = nil) {
            self.totalOrders = totalOrders
            self.totalRevenue = totalRevenue
            self.totalSpent = totalSpent
        }
    }
}

extension Mailchimp.Campaign.RssOpts.Frequency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "daily": .daily
            case "weekly": .weekly
            case "monthly": .monthly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .daily: "daily"
        case .weekly: "weekly"
        case .monthly: "monthly"
        case .other(let value): value
        }
    }
}

extension Mailchimp.Campaign.RssOpts.Schedule.WeeklySendDay {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sunday": .sunday
            case "monday": .monday
            case "tuesday": .tuesday
            case "wednesday": .wednesday
            case "thursday": .thursday
            case "friday": .friday
            case "saturday": .saturday
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sunday: "sunday"
        case .monday: "monday"
        case .tuesday: "tuesday"
        case .wednesday: "wednesday"
        case .thursday: "thursday"
        case .friday: "friday"
        case .saturday: "saturday"
        case .other(let value): value
        }
    }
}

extension Mailchimp.Campaign.RssOpts.Schedule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DailySend: Hashable, Sendable, JSON.Coded {
        public var friday: Bool?
        public var monday: Bool?
        public var saturday: Bool?
        public var sunday: Bool?
        public var thursday: Bool?
        public var tuesday: Bool?
        public var wednesday: Bool?

        public init(friday: Bool? = nil, monday: Bool? = nil, saturday: Bool? = nil, sunday: Bool? = nil, thursday: Bool? = nil, tuesday: Bool? = nil, wednesday: Bool? = nil) {
            self.friday = friday
            self.monday = monday
            self.saturday = saturday
            self.sunday = sunday
            self.thursday = thursday
            self.tuesday = tuesday
            self.wednesday = wednesday
        }
    }
}

extension Mailchimp.Campaign.RssOpts.Schedule {
    public enum WeeklySendDay: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sunday
        case monday
        case tuesday
        case wednesday
        case thursday
        case friday
        case saturday
        case other(String)
    }
}

extension Mailchimp.Campaign.RssOpts {
    public enum Frequency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daily
        case weekly
        case monthly
        case other(String)
    }
}

extension Mailchimp.Campaign.RssOpts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Schedule: Hashable, Sendable, JSON.Coded {
        public var dailySend: Mailchimp.Campaign.RssOpts.Schedule.DailySend?
        public var hour: Int64?
        public var monthlySendDate: Double?
        public var weeklySendDay: Mailchimp.Campaign.RssOpts.Schedule.WeeklySendDay?

        public init(
            dailySend: Mailchimp.Campaign.RssOpts.Schedule.DailySend? = nil,
            hour: Int64? = nil,
            monthlySendDate: Double? = nil,
            weeklySendDay: Mailchimp.Campaign.RssOpts.Schedule.WeeklySendDay? = nil
        ) {
            self.dailySend = dailySend
            self.hour = hour
            self.monthlySendDate = monthlySendDate
            self.weeklySendDay = weeklySendDay
        }
    }
}

extension Mailchimp.Campaign.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "save": .save
            case "paused": .paused
            case "schedule": .schedule
            case "sending": .sending
            case "sent": .sent
            case "canceled": .canceled
            case "canceling": .canceling
            case "archived": .archived
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .save: "save"
        case .paused: "paused"
        case .schedule: "schedule"
        case .sending: "sending"
        case .sent: "sent"
        case .canceled: "canceled"
        case .canceling: "canceling"
        case .archived: "archived"
        case .other(let value): value
        }
    }
}

extension Mailchimp.Campaign.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "regular": .regular
            case "plaintext": .plaintext
            case "absplit": .absplit
            case "rss": .rss
            case "variate": .variate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .regular: "regular"
        case .plaintext: "plaintext"
        case .absplit: "absplit"
        case .rss: "rss"
        case .variate: "variate"
        case .other(let value): value
        }
    }
}

extension Mailchimp.Campaign.VariateSettings.WinnerCriteria {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "opens": .opens
            case "clicks": .clicks
            case "manual": .manual
            case "total_revenue": .totalRevenue
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .opens: "opens"
        case .clicks: "clicks"
        case .manual: "manual"
        case .totalRevenue: "total_revenue"
        case .other(let value): value
        }
    }
}

extension Mailchimp.Campaign.VariateSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Combinations: Hashable, Sendable, JSON.Coded {
        public var contentDescription: Int64?
        public var fromName: Int64?
        public var id: String?
        public var recipients: Int64?
        public var replyTo: Int64?
        public var sendTime: Int64?
        public var subjectLine: Int64?

        public init(contentDescription: Int64? = nil, fromName: Int64? = nil, id: String? = nil, recipients: Int64? = nil, replyTo: Int64? = nil, sendTime: Int64? = nil, subjectLine: Int64? = nil) {
            self.contentDescription = contentDescription
            self.fromName = fromName
            self.id = id
            self.recipients = recipients
            self.replyTo = replyTo
            self.sendTime = sendTime
            self.subjectLine = subjectLine
        }
    }
}

extension Mailchimp.Campaign.VariateSettings {
    public enum WinnerCriteria: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case opens
        case clicks
        case manual
        case totalRevenue
        case other(String)
    }
}

extension Mailchimp.Campaign {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: Mailchimp.Campaign.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: Mailchimp.Campaign.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension Mailchimp.Campaign {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeliveryStatus: Hashable, Sendable, JSON.Coded {
        public var canCancel: Bool?
        public var emailsCanceled: Int64?
        public var emailsSent: Int64?
        public var enabled: Bool?
        public var status: Mailchimp.Campaign.DeliveryStatus.Status?

        public init(canCancel: Bool? = nil, emailsCanceled: Int64? = nil, emailsSent: Int64? = nil, enabled: Bool? = nil, status: Mailchimp.Campaign.DeliveryStatus.Status? = nil) {
            self.canCancel = canCancel
            self.emailsCanceled = emailsCanceled
            self.emailsSent = emailsSent
            self.enabled = enabled
            self.status = status
        }
    }
}

extension Mailchimp.Campaign {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Recipients: Hashable, Sendable, JSON.Coded {
        public var listId: String
        public var listName: String?
        public var recipientCount: Int64?
        public var segmentOpts: Mailchimp.Campaign.Recipients.SegmentOpts?
        public var segmentText: String?
        public var segments: Mailchimp.Campaign.Recipients.Segments?

        public init(
            listId: String,
            listName: String? = nil,
            recipientCount: Int64? = nil,
            segmentOpts: Mailchimp.Campaign.Recipients.SegmentOpts? = nil,
            segmentText: String? = nil,
            segments: Mailchimp.Campaign.Recipients.Segments? = nil
        ) {
            self.listId = listId
            self.listName = listName
            self.recipientCount = recipientCount
            self.segmentOpts = segmentOpts
            self.segmentText = segmentText
            self.segments = segments
        }
    }
}

extension Mailchimp.Campaign {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportSummary: Hashable, Sendable, JSON.Coded {
        public var clickRate: Double?
        public var clicks: Int64?
        public var ecommerce: Mailchimp.Campaign.ReportSummary.Ecommerce?
        public var openRate: Double?
        public var opens: Int64?
        public var subscriberClicks: Int64?
        public var uniqueOpens: Int64?

        public init(
            clickRate: Double? = nil,
            clicks: Int64? = nil,
            ecommerce: Mailchimp.Campaign.ReportSummary.Ecommerce? = nil,
            openRate: Double? = nil,
            opens: Int64? = nil,
            subscriberClicks: Int64? = nil,
            uniqueOpens: Int64? = nil
        ) {
            self.clickRate = clickRate
            self.clicks = clicks
            self.ecommerce = ecommerce
            self.openRate = openRate
            self.opens = opens
            self.subscriberClicks = subscriberClicks
            self.uniqueOpens = uniqueOpens
        }
    }
}

extension Mailchimp.Campaign {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RssOpts: Hashable, Sendable, JSON.Coded {
        public var feedUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var frequency: Mailchimp.Campaign.RssOpts.Frequency
        public var constrainRssImg: Bool?
        public var lastSent: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var schedule: Mailchimp.Campaign.RssOpts.Schedule?

        public init(
            feedUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            frequency: Mailchimp.Campaign.RssOpts.Frequency,
            constrainRssImg: Bool? = nil,
            lastSent: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            schedule: Mailchimp.Campaign.RssOpts.Schedule? = nil
        ) {
            self.feedUrl = feedUrl
            self.frequency = frequency
            self.constrainRssImg = constrainRssImg
            self.lastSent = lastSent
            self.schedule = schedule
        }
    }
}

extension Mailchimp.Campaign {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        public var authenticate: Bool?
        public var autoFbPost: [String]?
        public var autoFooter: Bool?
        public var autoTweet: Bool?
        public var dragAndDrop: Bool?
        public var fbComments: Bool?
        public var folderId: String?
        public var fromName: String?
        public var inlineCss: Bool?
        public var previewText: String?
        public var replyTo: String?
        public var subjectLine: String?
        public var templateId: Int64?
        public var timewarp: Bool?
        public var title: String?
        public var toName: String?
        public var useConversation: Bool?

        public init(
            authenticate: Bool? = nil,
            autoFbPost: [String]? = nil,
            autoFooter: Bool? = nil,
            autoTweet: Bool? = nil,
            dragAndDrop: Bool? = nil,
            fbComments: Bool? = nil,
            folderId: String? = nil,
            fromName: String? = nil,
            inlineCss: Bool? = nil,
            previewText: String? = nil,
            replyTo: String? = nil,
            subjectLine: String? = nil,
            templateId: Int64? = nil,
            timewarp: Bool? = nil,
            title: String? = nil,
            toName: String? = nil,
            useConversation: Bool? = nil
        ) {
            self.authenticate = authenticate
            self.autoFbPost = autoFbPost
            self.autoFooter = autoFooter
            self.autoTweet = autoTweet
            self.dragAndDrop = dragAndDrop
            self.fbComments = fbComments
            self.folderId = folderId
            self.fromName = fromName
            self.inlineCss = inlineCss
            self.previewText = previewText
            self.replyTo = replyTo
            self.subjectLine = subjectLine
            self.templateId = templateId
            self.timewarp = timewarp
            self.title = title
            self.toName = toName
            self.useConversation = useConversation
        }
    }
}

extension Mailchimp.Campaign {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SocialCard: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var imageUrl: String?
        public var title: String?

        public init(description: String? = nil, imageUrl: String? = nil, title: String? = nil) {
            self.description = description
            self.imageUrl = imageUrl
            self.title = title
        }
    }
}

extension Mailchimp.Campaign {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case save
        case paused
        case schedule
        case sending
        case sent
        case canceled
        case canceling
        case archived
        case other(String)
    }
}

extension Mailchimp.Campaign {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case regular
        case plaintext
        case absplit
        case rss
        case variate
        case other(String)
    }
}

extension Mailchimp.Campaign {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VariateSettings: Hashable, Sendable, JSON.Coded {
        public var winnerCriteria: Mailchimp.Campaign.VariateSettings.WinnerCriteria
        public var combinations: [Mailchimp.Campaign.VariateSettings.Combinations]?
        public var contents: [String]?
        public var fromNames: [String]?
        public var replyToAddresses: [String]?
        public var sendTimes: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var subjectLines: [String]?
        public var testSize: Int64?
        public var waitTime: Int64?
        public var winningCampaignId: String?
        public var winningCombinationId: String?

        public init(
            winnerCriteria: Mailchimp.Campaign.VariateSettings.WinnerCriteria,
            combinations: [Mailchimp.Campaign.VariateSettings.Combinations]? = nil,
            contents: [String]? = nil,
            fromNames: [String]? = nil,
            replyToAddresses: [String]? = nil,
            sendTimes: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            subjectLines: [String]? = nil,
            testSize: Int64? = nil,
            waitTime: Int64? = nil,
            winningCampaignId: String? = nil,
            winningCombinationId: String? = nil
        ) {
            self.winnerCriteria = winnerCriteria
            self.combinations = combinations
            self.contents = contents
            self.fromNames = fromNames
            self.replyToAddresses = replyToAddresses
            self.sendTimes = sendTimes
            self.subjectLines = subjectLines
            self.testSize = testSize
            self.waitTime = waitTime
            self.winningCampaignId = winningCampaignId
            self.winningCombinationId = winningCombinationId
        }
    }
}
