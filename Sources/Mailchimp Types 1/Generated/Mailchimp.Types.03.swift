public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Mailchimp_Publications

extension Mailchimp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationWorkflow: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [Mailchimp.AutomationWorkflow.Links]?
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var emailsSent: Int64?
        public var id: String?
        public var recipients: Mailchimp.AutomationWorkflow.Recipients?
        public var reportSummary: Mailchimp.AutomationWorkflow.ReportSummary?
        public var settings: Mailchimp.AutomationWorkflow.Settings?
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var status: Mailchimp.AutomationWorkflow.Status?
        public var tracking: Mailchimp.AutomationWorkflow.Tracking?
        public var triggerSettings: Mailchimp.AutomationWorkflow.TriggerSettings?

        public init(
            links: [Mailchimp.AutomationWorkflow.Links]? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            emailsSent: Int64? = nil,
            id: String? = nil,
            recipients: Mailchimp.AutomationWorkflow.Recipients? = nil,
            reportSummary: Mailchimp.AutomationWorkflow.ReportSummary? = nil,
            settings: Mailchimp.AutomationWorkflow.Settings? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            status: Mailchimp.AutomationWorkflow.Status? = nil,
            tracking: Mailchimp.AutomationWorkflow.Tracking? = nil,
            triggerSettings: Mailchimp.AutomationWorkflow.TriggerSettings? = nil
        ) {
            self.links = links
            self.createTime = createTime
            self.emailsSent = emailsSent
            self.id = id
            self.recipients = recipients
            self.reportSummary = reportSummary
            self.settings = settings
            self.startTime = startTime
            self.status = status
            self.tracking = tracking
            self.triggerSettings = triggerSettings
        }
    }
}

extension Mailchimp.AutomationWorkflow.Links.Method {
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

extension Mailchimp.AutomationWorkflow.Links {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.AimSegment.Op {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.AimSegment {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.AutomationSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.AutomationSegment.Op {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.AutomationSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case automation
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.AutomationSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case started
        case completed
        case notStarted
        case notCompleted
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.PollActivitySegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.PollActivitySegment.Op {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.PollActivitySegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case poll
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.PollActivitySegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case member
        case notmember
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.ConversationSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.ConversationSegment.Op {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.ConversationSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case conversation
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.ConversationSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case member
        case notmember
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.DateSegment.Field {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.DateSegment.Op {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.DateSegment {
    public enum Field: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case timestampOpt
        case infoChanged
        case ecommDate
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.DateSegment {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EmailClientSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EmailClientSegment.Op {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EmailClientSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case emailClient = "email_client"
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EmailClientSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case clientIs
        case clientNot
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.LanguageSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.LanguageSegment.Op {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.LanguageSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case language
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.LanguageSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case not
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.MemberRatingSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.MemberRatingSegment.Op {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.MemberRatingSegment.Value {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.MemberRatingSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rating
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.MemberRatingSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case not
        case greater
        case less
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.MemberRatingSegment {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SignupSourceSegment.ConditionType {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SignupSourceSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SignupSourceSegment.Op {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SignupSourceSegment {
    public enum ConditionType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signupSource = "SignupSource"
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SignupSourceSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case source
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SignupSourceSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sourceIs
        case sourceNot
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SurveyMonkeySegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SurveyMonkeySegment.Op {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SurveyMonkeySegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case surveyMonkey = "survey_monkey"
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SurveyMonkeySegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case started
        case completed
        case notStarted
        case notCompleted
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.VipSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.VipSegment.Op {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.VipSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gmonkey
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.VipSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case member
        case notmember
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.InterestsSegment.Op {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.InterestsSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case interestcontains
        case interestcontainsall
        case interestnotcontains
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EcommerceCategorySegment.Field {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EcommerceCategorySegment.Op {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EcommerceCategorySegment {
    public enum Field: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ecommCat
        case ecommProd
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EcommerceCategorySegment {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EcommerceNumberSegment.Field {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EcommerceNumberSegment.Op {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EcommerceNumberSegment.Value {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EcommerceNumberSegment {
    public enum Field: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ecommSpentAvg
        case ecommOrders
        case ecommProdAll
        case ecommAvgOrd
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EcommerceNumberSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case not
        case greater
        case less
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EcommerceNumberSegment {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EcommercePurchasedSegment.Op {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EcommercePurchasedSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case member
        case notmember
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EcommerceSpentSegment.Field {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EcommerceSpentSegment.Op {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EcommerceSpentSegment.Value {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EcommerceSpentSegment {
    public enum Field: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ecommSpentOne
        case ecommSpentAll
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EcommerceSpentSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case greater
        case less
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EcommerceSpentSegment {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EcommercePurchasedStoreSegment.Op {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EcommercePurchasedStoreSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case not
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.GoalActivitySegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.GoalActivitySegment.Op {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.GoalActivitySegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case goal
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.GoalActivitySegment {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.GoalTimestampSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.GoalTimestampSegment.Op {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.GoalTimestampSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case goalLastVisited = "goal_last_visited"
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.GoalTimestampSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case greater
        case less
        case `is`
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SimilarSubscribersSegmentMemberSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SimilarSubscribersSegmentMemberSegment.Op {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SimilarSubscribersSegmentMemberSegment.Value {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SimilarSubscribersSegmentMemberSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fuzzySegment = "fuzzy_segment"
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SimilarSubscribersSegmentMemberSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fuzzyIs
        case fuzzyNot
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SimilarSubscribersSegmentMemberSegment {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.StaticSegmentMemberSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.StaticSegmentMemberSegment.Op {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.StaticSegmentMemberSegment.Value {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.StaticSegmentMemberSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case staticSegment = "static_segment"
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.StaticSegmentMemberSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case staticIs
        case staticNot
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.StaticSegmentMemberSegment {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.LocationBasedSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.LocationBasedSegment.Op {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.LocationBasedSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ipgeo
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.LocationBasedSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ipgeocountry
        case ipgeonotcountry
        case ipgeostate
        case ipgeonotstate
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.GeolocationSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.GeolocationSegment.Op {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.GeolocationSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ipgeo
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.GeolocationSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ipgeoin
        case ipgeonotin
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.UsZipCodeSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.UsZipCodeSegment.Op {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.UsZipCodeSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ipgeo
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.UsZipCodeSegment {
    public enum Op: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ipgeoinzip
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.UnknownLocationBasedSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.UnknownLocationBasedSegment.Op {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.UnknownLocationBasedSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ipgeo
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.UnknownLocationBasedSegment {
    public enum Op: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ipgeounknown
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.ZipCodeLocationBasedSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.ZipCodeLocationBasedSegment.Op {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.ZipCodeLocationBasedSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ipgeo
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.ZipCodeLocationBasedSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ipgeoiszip
        case ipgeonotzip
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesAgeSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesAgeSegment.Op {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesAgeSegment.Value {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesAgeSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case socialAge = "social_age"
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesAgeSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case not
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesAgeSegment {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _1824
        case _2534
        case _3554
        case _55
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesGenderSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesGenderSegment.Op {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesGenderSegment.Value {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesGenderSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case socialGender = "social_gender"
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesGenderSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case not
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesGenderSegment {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case male
        case female
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesInfluenceSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesInfluenceSegment.Op {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesInfluenceSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case socialInfluence = "social_influence"
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesInfluenceSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case not
        case greater
        case less
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesSocialNetworkSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesSocialNetworkSegment.Op {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesSocialNetworkSegment.Value {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesSocialNetworkSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case socialNetwork = "social_network"
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesSocialNetworkSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case member
        case notmember
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesSocialNetworkSegment {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesSocialNetworkFollowSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesSocialNetworkFollowSegment.Op {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesSocialNetworkFollowSegment.Value {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesSocialNetworkFollowSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case socialNetwork = "social_network"
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesSocialNetworkFollowSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case follow
        case notfollow
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesSocialNetworkFollowSegment {
    public enum Value: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case twitterFollow = "twitter_follow"
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.AddressMergeFieldSegment.Op {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.AddressMergeFieldSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contains
        case notcontain
        case blank
        case blankNot
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.AddressZipMergeFieldSegment.Op {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.AddressZipMergeFieldSegment {
    public enum Op: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case geoin
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.BirthdayMergeFieldSegment.Op {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.BirthdayMergeFieldSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case not
        case blank
        case blankNot
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.DateMergeFieldSegment.Op {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.DateMergeFieldSegment {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.DropdownRadioMergeFieldSegment.Op {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.DropdownRadioMergeFieldSegment {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.TextOrNumberMergeFieldSegment.Op {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.TextOrNumberMergeFieldSegment {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EmailSegment.Field {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EmailSegment.Op {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EmailSegment {
    public enum Field: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case merge0
        case email
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EmailSegment {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.PredictedGenderSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.PredictedGenderSegment.Op {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.PredictedGenderSegment.Value {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.PredictedGenderSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case predictedGender = "predicted_gender"
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.PredictedGenderSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case not
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.PredictedGenderSegment {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case male
        case female
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.PredictedAgeSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.PredictedAgeSegment.Op {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.PredictedAgeSegment.Value {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.PredictedAgeSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case predictedAgeRange = "predicted_age_range"
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.PredictedAgeSegment {
    public enum Op: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `is`
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.PredictedAgeSegment {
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts {
    public static var coder: Mailchimp.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["field"] == .string("ipgeo") && json["op"] == .string("ipgeoinzip") {
                    return .usZipCodeSegment(try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.UsZipCodeSegment.coder.parse(json: json))
                }
                if json.isObject && json["condition_type"] == .string("SignupSource") && json["field"] == .string("source") {
                    return .signupSourceSegment(try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SignupSourceSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("social_network") && json["value"] == .string("twitter_follow") {
                    return .socialProfilesSocialNetworkFollowSegment(try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesSocialNetworkFollowSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("predicted_age_range") && json["op"] == .string("is") {
                    return .predictedAgeSegment(try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.PredictedAgeSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("ipgeo") && json["op"] == .string("ipgeounknown") {
                    return .unknownLocationBasedSegment(try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.UnknownLocationBasedSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("ipgeo") {
                    do throws(JSON.Error) {
                        return .geolocationSegment(try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.GeolocationSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["op"] == .string("geoin") {
                    return .addressZipMergeFieldSegment(try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.AddressZipMergeFieldSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("automation") {
                    return .automationSegment(try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.AutomationSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("poll") {
                    return .pollActivitySegment(try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.PollActivitySegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("conversation") {
                    return .conversationSegment(try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.ConversationSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("email_client") {
                    return .emailClientSegment(try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EmailClientSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("language") { return .languageSegment(try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.LanguageSegment.coder.parse(json: json)) }
                if json.isObject && json["field"] == .string("rating") {
                    return .memberRatingSegment(try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.MemberRatingSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("survey_monkey") {
                    return .surveyMonkeySegment(try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SurveyMonkeySegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("goal") {
                    return .goalActivitySegment(try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.GoalActivitySegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("goal_last_visited") {
                    return .goalTimestampSegment(try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.GoalTimestampSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("fuzzy_segment") {
                    return .similarSubscribersSegmentMemberSegment(try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SimilarSubscribersSegmentMemberSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("static_segment") {
                    return .staticSegmentMemberSegment(try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.StaticSegmentMemberSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("ipgeo") {
                    do throws(JSON.Error) {
                        return .locationBasedSegment(try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.LocationBasedSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["field"] == .string("ipgeo") {
                    return .zipCodeLocationBasedSegment(try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.ZipCodeLocationBasedSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("social_age") {
                    return .socialProfilesAgeSegment(try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesAgeSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("social_gender") {
                    return .socialProfilesGenderSegment(try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesGenderSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("social_influence") {
                    return .socialProfilesInfluenceSegment(try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesInfluenceSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("social_network") {
                    return .socialProfilesSocialNetworkSegment(try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesSocialNetworkSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("predicted_gender") {
                    return .predictedGenderSegment(try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.PredictedGenderSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("gmonkey") { return .vipSegment(try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.VipSegment.coder.parse(json: json)) }
                if json.isObject && Mailchimp.has(json, ["field", "op", "value"]) {
                    do throws(JSON.Error) {
                        return .dateSegment(try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.DateSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Mailchimp.has(json, ["field", "op", "value"]) {
                    return .ecommerceNumberSegment(try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EcommerceNumberSegment.coder.parse(json: json))
                }
                if json.isObject && Mailchimp.has(json, ["field", "op"]) {
                    do throws(JSON.Error) {
                        return .addressMergeFieldSegment(try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.AddressMergeFieldSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Mailchimp.has(json, ["field", "op"]) {
                    do throws(JSON.Error) {
                        return .birthdayMergeFieldSegment(try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.BirthdayMergeFieldSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Mailchimp.has(json, ["field", "op"]) {
                    do throws(JSON.Error) {
                        return .dateMergeFieldSegment(try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.DateMergeFieldSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Mailchimp.has(json, ["field", "op"]) {
                    do throws(JSON.Error) {
                        return .dropdownRadioMergeFieldSegment(try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.DropdownRadioMergeFieldSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Mailchimp.has(json, ["field", "op"]) {
                    do throws(JSON.Error) {
                        return .textOrNumberMergeFieldSegment(try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.TextOrNumberMergeFieldSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Mailchimp.has(json, ["field", "op"]) { return .emailSegment(try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EmailSegment.coder.parse(json: json)) }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .aimSegment(try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.AimSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .interestsSegment(try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.InterestsSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .ecommerceCategorySegment(try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EcommerceCategorySegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .ecommercePurchasedSegment(try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EcommercePurchasedSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .ecommerceSpentSegment(try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EcommerceSpentSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .ecommercePurchasedStoreSegment(try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EcommercePurchasedStoreSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .newSubscribersPrebuiltSegment(try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.NewSubscribersPrebuiltSegment.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .aimSegment(let value): try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.AimSegment.coder.json(value)
                case .automationSegment(let value): try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.AutomationSegment.coder.json(value)
                case .pollActivitySegment(let value): try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.PollActivitySegment.coder.json(value)
                case .conversationSegment(let value): try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.ConversationSegment.coder.json(value)
                case .dateSegment(let value): try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.DateSegment.coder.json(value)
                case .emailClientSegment(let value): try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EmailClientSegment.coder.json(value)
                case .languageSegment(let value): try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.LanguageSegment.coder.json(value)
                case .memberRatingSegment(let value): try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.MemberRatingSegment.coder.json(value)
                case .signupSourceSegment(let value): try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SignupSourceSegment.coder.json(value)
                case .surveyMonkeySegment(let value): try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SurveyMonkeySegment.coder.json(value)
                case .vipSegment(let value): try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.VipSegment.coder.json(value)
                case .interestsSegment(let value): try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.InterestsSegment.coder.json(value)
                case .ecommerceCategorySegment(let value): try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EcommerceCategorySegment.coder.json(value)
                case .ecommerceNumberSegment(let value): try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EcommerceNumberSegment.coder.json(value)
                case .ecommercePurchasedSegment(let value): try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EcommercePurchasedSegment.coder.json(value)
                case .ecommerceSpentSegment(let value): try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EcommerceSpentSegment.coder.json(value)
                case .ecommercePurchasedStoreSegment(let value): try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EcommercePurchasedStoreSegment.coder.json(value)
                case .goalActivitySegment(let value): try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.GoalActivitySegment.coder.json(value)
                case .goalTimestampSegment(let value): try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.GoalTimestampSegment.coder.json(value)
                case .similarSubscribersSegmentMemberSegment(let value): try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SimilarSubscribersSegmentMemberSegment.coder.json(value)
                case .staticSegmentMemberSegment(let value): try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.StaticSegmentMemberSegment.coder.json(value)
                case .locationBasedSegment(let value): try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.LocationBasedSegment.coder.json(value)
                case .geolocationSegment(let value): try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.GeolocationSegment.coder.json(value)
                case .usZipCodeSegment(let value): try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.UsZipCodeSegment.coder.json(value)
                case .unknownLocationBasedSegment(let value): try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.UnknownLocationBasedSegment.coder.json(value)
                case .zipCodeLocationBasedSegment(let value): try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.ZipCodeLocationBasedSegment.coder.json(value)
                case .socialProfilesAgeSegment(let value): try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesAgeSegment.coder.json(value)
                case .socialProfilesGenderSegment(let value): try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesGenderSegment.coder.json(value)
                case .socialProfilesInfluenceSegment(let value): try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesInfluenceSegment.coder.json(value)
                case .socialProfilesSocialNetworkSegment(let value): try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesSocialNetworkSegment.coder.json(value)
                case .socialProfilesSocialNetworkFollowSegment(let value): try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesSocialNetworkFollowSegment.coder.json(value)
                case .addressMergeFieldSegment(let value): try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.AddressMergeFieldSegment.coder.json(value)
                case .addressZipMergeFieldSegment(let value): try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.AddressZipMergeFieldSegment.coder.json(value)
                case .birthdayMergeFieldSegment(let value): try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.BirthdayMergeFieldSegment.coder.json(value)
                case .dateMergeFieldSegment(let value): try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.DateMergeFieldSegment.coder.json(value)
                case .dropdownRadioMergeFieldSegment(let value): try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.DropdownRadioMergeFieldSegment.coder.json(value)
                case .textOrNumberMergeFieldSegment(let value): try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.TextOrNumberMergeFieldSegment.coder.json(value)
                case .emailSegment(let value): try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EmailSegment.coder.json(value)
                case .predictedGenderSegment(let value): try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.PredictedGenderSegment.coder.json(value)
                case .predictedAgeSegment(let value): try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.PredictedAgeSegment.coder.json(value)
                case .newSubscribersPrebuiltSegment(let value): try Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.NewSubscribersPrebuiltSegment.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AimSegment: Hashable, Sendable, JSON.Coded {
        public var conditionType: String?
        public var field: String?
        public var op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.AimSegment.Op?
        public var value: String?

        public init(conditionType: String? = nil, field: String? = nil, op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.AimSegment.Op? = nil, value: String? = nil) {
            self.conditionType = conditionType
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.AutomationSegment.Field
        public var op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.AutomationSegment.Op
        public var value: String
        public var conditionType: String?

        public init(op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.AutomationSegment.Op, value: String, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .automation
        }

        private init(
            field: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.AutomationSegment.Field,
            op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.AutomationSegment.Op,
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PollActivitySegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.PollActivitySegment.Field
        public var op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.PollActivitySegment.Op
        public var value: Double
        public var conditionType: String?

        public init(op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.PollActivitySegment.Op, value: Double, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .poll
        }

        private init(
            field: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.PollActivitySegment.Field,
            op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.PollActivitySegment.Op,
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.ConversationSegment.Field
        public var op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.ConversationSegment.Op
        public var value: String
        public var conditionType: String?

        public init(op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.ConversationSegment.Op, value: String, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .conversation
        }

        private init(
            field: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.ConversationSegment.Field,
            op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.ConversationSegment.Op,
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DateSegment: Hashable, Sendable, JSON.Coded {
        public var field: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.DateSegment.Field
        public var op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.DateSegment.Op
        public var value: String
        public var conditionType: String?
        public var extra: String?

        public init(
            field: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.DateSegment.Field,
            op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.DateSegment.Op,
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailClientSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EmailClientSegment.Field
        public var op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EmailClientSegment.Op
        public var value: String
        public var conditionType: String?

        public init(op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EmailClientSegment.Op, value: String, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .emailClient
        }

        private init(
            field: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EmailClientSegment.Field,
            op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EmailClientSegment.Op,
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LanguageSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.LanguageSegment.Field
        public var op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.LanguageSegment.Op
        public var value: String
        public var conditionType: String?

        public init(op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.LanguageSegment.Op, value: String, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .language
        }

        private init(
            field: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.LanguageSegment.Field,
            op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.LanguageSegment.Op,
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MemberRatingSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.MemberRatingSegment.Field
        public var op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.MemberRatingSegment.Op
        public var value: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.MemberRatingSegment.Value
        public var conditionType: String?

        public init(
            op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.MemberRatingSegment.Op,
            value: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.MemberRatingSegment.Value,
            conditionType: String? = nil
        ) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .rating
        }

        private init(
            field: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.MemberRatingSegment.Field,
            op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.MemberRatingSegment.Op,
            value: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.MemberRatingSegment.Value,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignupSourceSegment: Hashable, Sendable, JSON.Coded {
        public let conditionType: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SignupSourceSegment.ConditionType
        public let field: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SignupSourceSegment.Field
        public var op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SignupSourceSegment.Op
        public var value: String?

        public init(op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SignupSourceSegment.Op, value: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = .signupSource
            self.field = .source
        }

        private init(
            conditionType: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SignupSourceSegment.ConditionType,
            field: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SignupSourceSegment.Field,
            op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SignupSourceSegment.Op,
            value: String?
        ) {
            self.conditionType = conditionType
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SurveyMonkeySegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SurveyMonkeySegment.Field
        public var op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SurveyMonkeySegment.Op
        public var value: String
        public var conditionType: String?

        public init(op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SurveyMonkeySegment.Op, value: String, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .surveyMonkey
        }

        private init(
            field: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SurveyMonkeySegment.Field,
            op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SurveyMonkeySegment.Op,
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VipSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.VipSegment.Field
        public var op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.VipSegment.Op
        public var conditionType: String?

        public init(op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.VipSegment.Op, conditionType: String? = nil) {
            self.op = op
            self.conditionType = conditionType
            self.field = .gmonkey
        }

        private init(field: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.VipSegment.Field, op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.VipSegment.Op, conditionType: String?) {
            self.field = field
            self.op = op
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InterestsSegment: Hashable, Sendable, JSON.Coded {
        public var conditionType: String?
        public var field: String?
        public var op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.InterestsSegment.Op?
        public var value: [String]?

        public init(conditionType: String? = nil, field: String? = nil, op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.InterestsSegment.Op? = nil, value: [String]? = nil) {
            self.conditionType = conditionType
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EcommerceCategorySegment: Hashable, Sendable, JSON.Coded {
        public var conditionType: String?
        public var field: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EcommerceCategorySegment.Field?
        public var op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EcommerceCategorySegment.Op?
        public var value: String?

        public init(
            conditionType: String? = nil,
            field: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EcommerceCategorySegment.Field? = nil,
            op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EcommerceCategorySegment.Op? = nil,
            value: String? = nil
        ) {
            self.conditionType = conditionType
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EcommerceNumberSegment: Hashable, Sendable, JSON.Coded {
        public var field: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EcommerceNumberSegment.Field
        public var op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EcommerceNumberSegment.Op
        public var value: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EcommerceNumberSegment.Value
        public var conditionType: String?

        public init(
            field: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EcommerceNumberSegment.Field,
            op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EcommerceNumberSegment.Op,
            value: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EcommerceNumberSegment.Value,
            conditionType: String? = nil
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EcommercePurchasedSegment: Hashable, Sendable, JSON.Coded {
        public var conditionType: String?
        public var field: String?
        public var op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EcommercePurchasedSegment.Op?

        public init(conditionType: String? = nil, field: String? = nil, op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EcommercePurchasedSegment.Op? = nil) {
            self.conditionType = conditionType
            self.field = field
            self.op = op
        }
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EcommerceSpentSegment: Hashable, Sendable, JSON.Coded {
        public var conditionType: String?
        public var field: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EcommerceSpentSegment.Field?
        public var op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EcommerceSpentSegment.Op?
        public var value: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EcommerceSpentSegment.Value?

        public init(
            conditionType: String? = nil,
            field: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EcommerceSpentSegment.Field? = nil,
            op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EcommerceSpentSegment.Op? = nil,
            value: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EcommerceSpentSegment.Value? = nil
        ) {
            self.conditionType = conditionType
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EcommercePurchasedStoreSegment: Hashable, Sendable, JSON.Coded {
        public var conditionType: String?
        public var field: String?
        public var op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EcommercePurchasedStoreSegment.Op?
        public var value: String?

        public init(conditionType: String? = nil, field: String? = nil, op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EcommercePurchasedStoreSegment.Op? = nil, value: String? = nil) {
            self.conditionType = conditionType
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoalActivitySegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.GoalActivitySegment.Field
        public var op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.GoalActivitySegment.Op
        public var value: String
        public var conditionType: String?

        public init(op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.GoalActivitySegment.Op, value: String, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .goal
        }

        private init(
            field: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.GoalActivitySegment.Field,
            op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.GoalActivitySegment.Op,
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoalTimestampSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.GoalTimestampSegment.Field
        public var op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.GoalTimestampSegment.Op
        public var value: String
        public var conditionType: String?

        public init(op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.GoalTimestampSegment.Op, value: String, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .goalLastVisited
        }

        private init(
            field: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.GoalTimestampSegment.Field,
            op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.GoalTimestampSegment.Op,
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SimilarSubscribersSegmentMemberSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SimilarSubscribersSegmentMemberSegment.Field
        public var op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SimilarSubscribersSegmentMemberSegment.Op
        public var value: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SimilarSubscribersSegmentMemberSegment.Value
        public var conditionType: String?

        public init(
            op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SimilarSubscribersSegmentMemberSegment.Op,
            value: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SimilarSubscribersSegmentMemberSegment.Value,
            conditionType: String? = nil
        ) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .fuzzySegment
        }

        private init(
            field: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SimilarSubscribersSegmentMemberSegment.Field,
            op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SimilarSubscribersSegmentMemberSegment.Op,
            value: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SimilarSubscribersSegmentMemberSegment.Value,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StaticSegmentMemberSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.StaticSegmentMemberSegment.Field
        public var op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.StaticSegmentMemberSegment.Op
        public var value: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.StaticSegmentMemberSegment.Value
        public var conditionType: String?

        public init(
            op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.StaticSegmentMemberSegment.Op,
            value: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.StaticSegmentMemberSegment.Value,
            conditionType: String? = nil
        ) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .staticSegment
        }

        private init(
            field: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.StaticSegmentMemberSegment.Field,
            op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.StaticSegmentMemberSegment.Op,
            value: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.StaticSegmentMemberSegment.Value,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LocationBasedSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.LocationBasedSegment.Field
        public var op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.LocationBasedSegment.Op
        public var value: String
        public var conditionType: String?

        public init(op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.LocationBasedSegment.Op, value: String, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .ipgeo
        }

        private init(
            field: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.LocationBasedSegment.Field,
            op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.LocationBasedSegment.Op,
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GeolocationSegment: Hashable, Sendable, JSON.Coded {
        public var addr: String
        public let field: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.GeolocationSegment.Field
        public var lat: String
        public var lng: String
        public var op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.GeolocationSegment.Op
        public var value: Int64
        public var conditionType: String?

        public init(addr: String, lat: String, lng: String, op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.GeolocationSegment.Op, value: Int64, conditionType: String? = nil) {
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
            field: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.GeolocationSegment.Field,
            lat: String,
            lng: String,
            op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.GeolocationSegment.Op,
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsZipCodeSegment: Hashable, Sendable, JSON.Coded {
        public var extra: Int64
        public let field: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.UsZipCodeSegment.Field
        public let op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.UsZipCodeSegment.Op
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
            field: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.UsZipCodeSegment.Field,
            op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.UsZipCodeSegment.Op,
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnknownLocationBasedSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.UnknownLocationBasedSegment.Field
        public let op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.UnknownLocationBasedSegment.Op
        public var conditionType: String?

        public init(conditionType: String? = nil) {
            self.conditionType = conditionType
            self.field = .ipgeo
            self.op = .ipgeounknown
        }

        private init(
            field: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.UnknownLocationBasedSegment.Field,
            op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.UnknownLocationBasedSegment.Op,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZipCodeLocationBasedSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.ZipCodeLocationBasedSegment.Field
        public var op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.ZipCodeLocationBasedSegment.Op
        public var value: Int64
        public var conditionType: String?

        public init(op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.ZipCodeLocationBasedSegment.Op, value: Int64, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .ipgeo
        }

        private init(
            field: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.ZipCodeLocationBasedSegment.Field,
            op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.ZipCodeLocationBasedSegment.Op,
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SocialProfilesAgeSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesAgeSegment.Field
        public var op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesAgeSegment.Op
        public var value: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesAgeSegment.Value
        public var conditionType: String?

        public init(
            op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesAgeSegment.Op,
            value: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesAgeSegment.Value,
            conditionType: String? = nil
        ) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .socialAge
        }

        private init(
            field: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesAgeSegment.Field,
            op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesAgeSegment.Op,
            value: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesAgeSegment.Value,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SocialProfilesGenderSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesGenderSegment.Field
        public var op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesGenderSegment.Op
        public var value: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesGenderSegment.Value
        public var conditionType: String?

        public init(
            op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesGenderSegment.Op,
            value: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesGenderSegment.Value,
            conditionType: String? = nil
        ) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .socialGender
        }

        private init(
            field: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesGenderSegment.Field,
            op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesGenderSegment.Op,
            value: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesGenderSegment.Value,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SocialProfilesInfluenceSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesInfluenceSegment.Field
        public var op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesInfluenceSegment.Op
        public var value: Double
        public var conditionType: String?

        public init(op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesInfluenceSegment.Op, value: Double, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .socialInfluence
        }

        private init(
            field: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesInfluenceSegment.Field,
            op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesInfluenceSegment.Op,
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SocialProfilesSocialNetworkSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesSocialNetworkSegment.Field
        public var op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesSocialNetworkSegment.Op
        public var value: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesSocialNetworkSegment.Value
        public var conditionType: String?

        public init(
            op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesSocialNetworkSegment.Op,
            value: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesSocialNetworkSegment.Value,
            conditionType: String? = nil
        ) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .socialNetwork
        }

        private init(
            field: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesSocialNetworkSegment.Field,
            op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesSocialNetworkSegment.Op,
            value: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesSocialNetworkSegment.Value,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SocialProfilesSocialNetworkFollowSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesSocialNetworkFollowSegment.Field
        public var op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesSocialNetworkFollowSegment.Op
        public let value: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesSocialNetworkFollowSegment.Value
        public var conditionType: String?

        public init(op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesSocialNetworkFollowSegment.Op, conditionType: String? = nil) {
            self.op = op
            self.conditionType = conditionType
            self.field = .socialNetwork
            self.value = .twitterFollow
        }

        private init(
            field: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesSocialNetworkFollowSegment.Field,
            op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesSocialNetworkFollowSegment.Op,
            value: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesSocialNetworkFollowSegment.Value,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddressMergeFieldSegment: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.AddressMergeFieldSegment.Op
        public var conditionType: String?
        public var value: String?

        public init(field: String, op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.AddressMergeFieldSegment.Op, conditionType: String? = nil, value: String? = nil) {
            self.field = field
            self.op = op
            self.conditionType = conditionType
            self.value = value
        }
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddressZipMergeFieldSegment: Hashable, Sendable, JSON.Coded {
        public var extra: String
        public var field: String
        public let op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.AddressZipMergeFieldSegment.Op
        public var value: String
        public var conditionType: String?

        public init(extra: String, field: String, value: String, conditionType: String? = nil) {
            self.extra = extra
            self.field = field
            self.value = value
            self.conditionType = conditionType
            self.op = .geoin
        }

        private init(extra: String, field: String, op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.AddressZipMergeFieldSegment.Op, value: String, conditionType: String?) {
            self.extra = extra
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BirthdayMergeFieldSegment: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.BirthdayMergeFieldSegment.Op
        public var conditionType: String?
        public var value: String?

        public init(field: String, op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.BirthdayMergeFieldSegment.Op, conditionType: String? = nil, value: String? = nil) {
            self.field = field
            self.op = op
            self.conditionType = conditionType
            self.value = value
        }
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DateMergeFieldSegment: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.DateMergeFieldSegment.Op
        public var conditionType: String?
        public var value: String?

        public init(field: String, op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.DateMergeFieldSegment.Op, conditionType: String? = nil, value: String? = nil) {
            self.field = field
            self.op = op
            self.conditionType = conditionType
            self.value = value
        }
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DropdownRadioMergeFieldSegment: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.DropdownRadioMergeFieldSegment.Op
        public var conditionType: String?
        public var value: String?

        public init(field: String, op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.DropdownRadioMergeFieldSegment.Op, conditionType: String? = nil, value: String? = nil) {
            self.field = field
            self.op = op
            self.conditionType = conditionType
            self.value = value
        }
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextOrNumberMergeFieldSegment: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.TextOrNumberMergeFieldSegment.Op
        public var conditionType: String?
        public var value: String?

        public init(field: String, op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.TextOrNumberMergeFieldSegment.Op, conditionType: String? = nil, value: String? = nil) {
            self.field = field
            self.op = op
            self.conditionType = conditionType
            self.value = value
        }
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSegment: Hashable, Sendable, JSON.Coded {
        public var field: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EmailSegment.Field
        public var op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EmailSegment.Op
        public var conditionType: String?
        public var value: String?

        public init(
            field: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EmailSegment.Field,
            op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EmailSegment.Op,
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

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PredictedGenderSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.PredictedGenderSegment.Field
        public var op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.PredictedGenderSegment.Op
        public var value: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.PredictedGenderSegment.Value
        public var conditionType: String?

        public init(
            op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.PredictedGenderSegment.Op,
            value: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.PredictedGenderSegment.Value,
            conditionType: String? = nil
        ) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .predictedGender
        }

        private init(
            field: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.PredictedGenderSegment.Field,
            op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.PredictedGenderSegment.Op,
            value: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.PredictedGenderSegment.Value,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PredictedAgeSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.PredictedAgeSegment.Field
        public let op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.PredictedAgeSegment.Op
        public var value: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.PredictedAgeSegment.Value
        public var conditionType: String?

        public init(value: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.PredictedAgeSegment.Value, conditionType: String? = nil) {
            self.value = value
            self.conditionType = conditionType
            self.field = .predictedAgeRange
            self.op = .`is`
        }

        private init(
            field: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.PredictedAgeSegment.Field,
            op: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.PredictedAgeSegment.Op,
            value: Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.PredictedAgeSegment.Value,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.AutomationWorkflow.Recipients.SegmentOpts {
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

extension Mailchimp.AutomationWorkflow.Recipients {
    public enum SegmentOpts: Hashable, Sendable, JSON.Coded {
        indirect case aimSegment(Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.AimSegment)
        indirect case automationSegment(Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.AutomationSegment)
        indirect case pollActivitySegment(Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.PollActivitySegment)
        indirect case conversationSegment(Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.ConversationSegment)
        indirect case dateSegment(Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.DateSegment)
        indirect case emailClientSegment(Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EmailClientSegment)
        indirect case languageSegment(Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.LanguageSegment)
        indirect case memberRatingSegment(Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.MemberRatingSegment)
        indirect case signupSourceSegment(Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SignupSourceSegment)
        indirect case surveyMonkeySegment(Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SurveyMonkeySegment)
        indirect case vipSegment(Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.VipSegment)
        indirect case interestsSegment(Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.InterestsSegment)
        indirect case ecommerceCategorySegment(Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EcommerceCategorySegment)
        indirect case ecommerceNumberSegment(Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EcommerceNumberSegment)
        indirect case ecommercePurchasedSegment(Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EcommercePurchasedSegment)
        indirect case ecommerceSpentSegment(Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EcommerceSpentSegment)
        indirect case ecommercePurchasedStoreSegment(Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EcommercePurchasedStoreSegment)
        indirect case goalActivitySegment(Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.GoalActivitySegment)
        indirect case goalTimestampSegment(Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.GoalTimestampSegment)
        indirect case similarSubscribersSegmentMemberSegment(Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SimilarSubscribersSegmentMemberSegment)
        indirect case staticSegmentMemberSegment(Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.StaticSegmentMemberSegment)
        indirect case locationBasedSegment(Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.LocationBasedSegment)
        indirect case geolocationSegment(Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.GeolocationSegment)
        indirect case usZipCodeSegment(Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.UsZipCodeSegment)
        indirect case unknownLocationBasedSegment(Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.UnknownLocationBasedSegment)
        indirect case zipCodeLocationBasedSegment(Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.ZipCodeLocationBasedSegment)
        indirect case socialProfilesAgeSegment(Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesAgeSegment)
        indirect case socialProfilesGenderSegment(Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesGenderSegment)
        indirect case socialProfilesInfluenceSegment(Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesInfluenceSegment)
        indirect case socialProfilesSocialNetworkSegment(Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesSocialNetworkSegment)
        indirect case socialProfilesSocialNetworkFollowSegment(Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.SocialProfilesSocialNetworkFollowSegment)
        indirect case addressMergeFieldSegment(Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.AddressMergeFieldSegment)
        indirect case addressZipMergeFieldSegment(Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.AddressZipMergeFieldSegment)
        indirect case birthdayMergeFieldSegment(Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.BirthdayMergeFieldSegment)
        indirect case dateMergeFieldSegment(Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.DateMergeFieldSegment)
        indirect case dropdownRadioMergeFieldSegment(Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.DropdownRadioMergeFieldSegment)
        indirect case textOrNumberMergeFieldSegment(Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.TextOrNumberMergeFieldSegment)
        indirect case emailSegment(Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.EmailSegment)
        indirect case predictedGenderSegment(Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.PredictedGenderSegment)
        indirect case predictedAgeSegment(Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.PredictedAgeSegment)
        indirect case newSubscribersPrebuiltSegment(Mailchimp.AutomationWorkflow.Recipients.SegmentOpts.NewSubscribersPrebuiltSegment)
        case other(JSON)
    }
}

extension Mailchimp.AutomationWorkflow.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "save": .save
            case "paused": .paused
            case "sending": .sending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .save: "save"
        case .paused: "paused"
        case .sending: "sending"
        case .other(let value): value
        }
    }
}

extension Mailchimp.AutomationWorkflow.Tracking {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Capsule: Hashable, Sendable, JSON.Coded {
        public var notes: Bool?

        public init(notes: Bool? = nil) {
            self.notes = notes
        }
    }
}

extension Mailchimp.AutomationWorkflow.Tracking {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Salesforce: Hashable, Sendable, JSON.Coded {
        public var campaign: Bool?
        public var notes: Bool?

        public init(campaign: Bool? = nil, notes: Bool? = nil) {
            self.campaign = campaign
            self.notes = notes
        }
    }
}

extension Mailchimp.AutomationWorkflow.TriggerSettings.Runtime.Days {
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

extension Mailchimp.AutomationWorkflow.TriggerSettings.Runtime.Hours.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "send_asap": .sendAsap
            case "send_between": .sendBetween
            case "send_at": .sendAt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sendAsap: "send_asap"
        case .sendBetween: "send_between"
        case .sendAt: "send_at"
        case .other(let value): value
        }
    }
}

extension Mailchimp.AutomationWorkflow.TriggerSettings.Runtime.Hours {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sendAsap
        case sendBetween
        case sendAt
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflow.TriggerSettings.Runtime {
    public enum Days: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension Mailchimp.AutomationWorkflow.TriggerSettings.Runtime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Hours: Hashable, Sendable, JSON.Coded {
        public var type: Mailchimp.AutomationWorkflow.TriggerSettings.Runtime.Hours.TypeValue

        public init(type: Mailchimp.AutomationWorkflow.TriggerSettings.Runtime.Hours.TypeValue) {
            self.type = type
        }
    }
}

extension Mailchimp.AutomationWorkflow.TriggerSettings.WorkflowType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "abandonedBrowse": .abandonedBrowse
            case "abandonedCart": .abandonedCart
            case "api": .api
            case "bestCustomers": .bestCustomers
            case "categoryFollowup": .categoryFollowup
            case "dateAdded": .dateAdded
            case "emailFollowup": .emailFollowup
            case "emailSeries": .emailSeries
            case "groupAdd": .groupAdd
            case "groupRemove": .groupRemove
            case "mandrill": .mandrill
            case "productFollowup": .productFollowup
            case "purchaseFollowup": .purchaseFollowup
            case "recurringEvent": .recurringEvent
            case "specialEvent": .specialEvent
            case "visitUrl": .visitUrl
            case "welcomeSeries": .welcomeSeries
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .abandonedBrowse: "abandonedBrowse"
        case .abandonedCart: "abandonedCart"
        case .api: "api"
        case .bestCustomers: "bestCustomers"
        case .categoryFollowup: "categoryFollowup"
        case .dateAdded: "dateAdded"
        case .emailFollowup: "emailFollowup"
        case .emailSeries: "emailSeries"
        case .groupAdd: "groupAdd"
        case .groupRemove: "groupRemove"
        case .mandrill: "mandrill"
        case .productFollowup: "productFollowup"
        case .purchaseFollowup: "purchaseFollowup"
        case .recurringEvent: "recurringEvent"
        case .specialEvent: "specialEvent"
        case .visitUrl: "visitUrl"
        case .welcomeSeries: "welcomeSeries"
        case .other(let value): value
        }
    }
}

extension Mailchimp.AutomationWorkflow.TriggerSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Runtime: Hashable, Sendable, JSON.Coded {
        public var days: [Mailchimp.AutomationWorkflow.TriggerSettings.Runtime.Days]?
        public var hours: Mailchimp.AutomationWorkflow.TriggerSettings.Runtime.Hours?

        public init(days: [Mailchimp.AutomationWorkflow.TriggerSettings.Runtime.Days]? = nil, hours: Mailchimp.AutomationWorkflow.TriggerSettings.Runtime.Hours? = nil) {
            self.days = days
            self.hours = hours
        }
    }
}

extension Mailchimp.AutomationWorkflow.TriggerSettings {
    public enum WorkflowType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case abandonedBrowse
        case abandonedCart
        case api
        case bestCustomers
        case categoryFollowup
        case dateAdded
        case emailFollowup
        case emailSeries
        case groupAdd
        case groupRemove
        case mandrill
        case productFollowup
        case purchaseFollowup
        case recurringEvent
        case specialEvent
        case visitUrl
        case welcomeSeries
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflow {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: Mailchimp.AutomationWorkflow.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: Mailchimp.AutomationWorkflow.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension Mailchimp.AutomationWorkflow {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Recipients: Hashable, Sendable, JSON.Coded {
        public var listId: String?
        public var listIsActive: Bool?
        public var listName: String?
        public var segmentOpts: [Mailchimp.AutomationWorkflow.Recipients.SegmentOpts]?
        public var storeId: String?

        public init(listId: String? = nil, listIsActive: Bool? = nil, listName: String? = nil, segmentOpts: [Mailchimp.AutomationWorkflow.Recipients.SegmentOpts]? = nil, storeId: String? = nil) {
            self.listId = listId
            self.listIsActive = listIsActive
            self.listName = listName
            self.segmentOpts = segmentOpts
            self.storeId = storeId
        }
    }
}

extension Mailchimp.AutomationWorkflow {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportSummary: Hashable, Sendable, JSON.Coded {
        public var clickRate: Double?
        public var clicks: Int64?
        public var openRate: Double?
        public var opens: Int64?
        public var subscriberClicks: Int64?
        public var uniqueOpens: Int64?

        public init(clickRate: Double? = nil, clicks: Int64? = nil, openRate: Double? = nil, opens: Int64? = nil, subscriberClicks: Int64? = nil, uniqueOpens: Int64? = nil) {
            self.clickRate = clickRate
            self.clicks = clicks
            self.openRate = openRate
            self.opens = opens
            self.subscriberClicks = subscriberClicks
            self.uniqueOpens = uniqueOpens
        }
    }
}

extension Mailchimp.AutomationWorkflow {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        public var authenticate: Bool?
        public var autoFooter: Bool?
        public var fromName: String?
        public var inlineCss: Bool?
        public var replyTo: String?
        public var title: String?
        public var toName: String?
        public var useConversation: Bool?

        public init(
            authenticate: Bool? = nil,
            autoFooter: Bool? = nil,
            fromName: String? = nil,
            inlineCss: Bool? = nil,
            replyTo: String? = nil,
            title: String? = nil,
            toName: String? = nil,
            useConversation: Bool? = nil
        ) {
            self.authenticate = authenticate
            self.autoFooter = autoFooter
            self.fromName = fromName
            self.inlineCss = inlineCss
            self.replyTo = replyTo
            self.title = title
            self.toName = toName
            self.useConversation = useConversation
        }
    }
}

extension Mailchimp.AutomationWorkflow {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case save
        case paused
        case sending
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflow {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tracking: Hashable, Sendable, JSON.Coded {
        public var capsule: Mailchimp.AutomationWorkflow.Tracking.Capsule?
        public var clicktale: String?
        public var ecomm360: Bool?
        public var goalTracking: Bool?
        public var googleAnalytics: String?
        public var htmlClicks: Bool?
        public var opens: Bool?
        public var salesforce: Mailchimp.AutomationWorkflow.Tracking.Salesforce?
        public var textClicks: Bool?

        public init(
            capsule: Mailchimp.AutomationWorkflow.Tracking.Capsule? = nil,
            clicktale: String? = nil,
            ecomm360: Bool? = nil,
            goalTracking: Bool? = nil,
            googleAnalytics: String? = nil,
            htmlClicks: Bool? = nil,
            opens: Bool? = nil,
            salesforce: Mailchimp.AutomationWorkflow.Tracking.Salesforce? = nil,
            textClicks: Bool? = nil
        ) {
            self.capsule = capsule
            self.clicktale = clicktale
            self.ecomm360 = ecomm360
            self.goalTracking = goalTracking
            self.googleAnalytics = googleAnalytics
            self.htmlClicks = htmlClicks
            self.opens = opens
            self.salesforce = salesforce
            self.textClicks = textClicks
        }
    }
}

extension Mailchimp.AutomationWorkflow {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TriggerSettings: Hashable, Sendable, JSON.Coded {
        public var workflowType: Mailchimp.AutomationWorkflow.TriggerSettings.WorkflowType
        public var runtime: Mailchimp.AutomationWorkflow.TriggerSettings.Runtime?
        public var workflowEmailsCount: Int64?
        public var workflowTitle: String?

        public init(
            workflowType: Mailchimp.AutomationWorkflow.TriggerSettings.WorkflowType,
            runtime: Mailchimp.AutomationWorkflow.TriggerSettings.Runtime? = nil,
            workflowEmailsCount: Int64? = nil,
            workflowTitle: String? = nil
        ) {
            self.workflowType = workflowType
            self.runtime = runtime
            self.workflowEmailsCount = workflowEmailsCount
            self.workflowTitle = workflowTitle
        }
    }
}
