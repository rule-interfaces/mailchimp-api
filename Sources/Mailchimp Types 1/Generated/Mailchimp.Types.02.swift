public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Mailchimp_Publications

extension Mailchimp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationWorkflowEmail: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [Mailchimp.AutomationWorkflowEmail.Links]?
        public var archiveUrl: String?
        public var contentType: String?
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var delay: Mailchimp.AutomationWorkflowEmail.Delay?
        public var emailsSent: Int64?
        public var hasLogoMergeTag: Bool?
        public var id: String?
        public var needsBlockRefresh: Bool?
        public var position: Int64?
        public var recipients: Mailchimp.AutomationWorkflowEmail.Recipients?
        public var reportSummary: Mailchimp.AutomationWorkflowEmail.ReportSummary?
        public var sendTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var settings: Mailchimp.AutomationWorkflowEmail.Settings?
        public var socialCard: Mailchimp.AutomationWorkflowEmail.SocialCard?
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var status: Mailchimp.AutomationWorkflowEmail.Status?
        public var tracking: Mailchimp.AutomationWorkflowEmail.Tracking?
        public var triggerSettings: Mailchimp.AutomationWorkflowEmail.TriggerSettings?
        public var webId: Int64?
        public var workflowId: String?

        @inline(never)
        public init(
            links: [Mailchimp.AutomationWorkflowEmail.Links]? = nil,
            archiveUrl: String? = nil,
            contentType: String? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            delay: Mailchimp.AutomationWorkflowEmail.Delay? = nil,
            emailsSent: Int64? = nil,
            hasLogoMergeTag: Bool? = nil,
            id: String? = nil,
            needsBlockRefresh: Bool? = nil,
            position: Int64? = nil,
            recipients: Mailchimp.AutomationWorkflowEmail.Recipients? = nil,
            reportSummary: Mailchimp.AutomationWorkflowEmail.ReportSummary? = nil,
            sendTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            settings: Mailchimp.AutomationWorkflowEmail.Settings? = nil,
            socialCard: Mailchimp.AutomationWorkflowEmail.SocialCard? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            status: Mailchimp.AutomationWorkflowEmail.Status? = nil,
            tracking: Mailchimp.AutomationWorkflowEmail.Tracking? = nil,
            triggerSettings: Mailchimp.AutomationWorkflowEmail.TriggerSettings? = nil,
            webId: Int64? = nil,
            workflowId: String? = nil
        ) {
            self.links = links
            self.archiveUrl = archiveUrl
            self.contentType = contentType
            self.createTime = createTime
            self.delay = delay
            self.emailsSent = emailsSent
            self.hasLogoMergeTag = hasLogoMergeTag
            self.id = id
            self.needsBlockRefresh = needsBlockRefresh
            self.position = position
            self.recipients = recipients
            self.reportSummary = reportSummary
            self.sendTime = sendTime
            self.settings = settings
            self.socialCard = socialCard
            self.startTime = startTime
            self.status = status
            self.tracking = tracking
            self.triggerSettings = triggerSettings
            self.webId = webId
            self.workflowId = workflowId
        }
    }
}

extension Mailchimp.AutomationWorkflowEmail.Links.Method {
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

extension Mailchimp.AutomationWorkflowEmail.Links {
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

extension Mailchimp.AutomationWorkflowEmail.Delay.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "previous_campaign_sent": .previousCampaignSent
            case "previous_campaign_opened": .previousCampaignOpened
            case "previous_campaign_not_opened": .previousCampaignNotOpened
            case "previous_campaign_clicked_any": .previousCampaignClickedAny
            case "previous_campaign_not_clicked_any": .previousCampaignNotClickedAny
            case "previous_campaign_specific_clicked": .previousCampaignSpecificClicked
            case "ecomm_bought_any": .ecommBoughtAny
            case "ecomm_bought_product": .ecommBoughtProduct
            case "ecomm_bought_category": .ecommBoughtCategory
            case "ecomm_not_bought_any": .ecommNotBoughtAny
            case "ecomm_abandoned_cart": .ecommAbandonedCart
            case "campaign_sent": .campaignSent
            case "opened_email": .openedEmail
            case "not_opened_email": .notOpenedEmail
            case "clicked_email": .clickedEmail
            case "not_clicked_email": .notClickedEmail
            case "campaign_specific_clicked": .campaignSpecificClicked
            case "manual": .manual
            case "signup": .signup
            case "merge_changed": .mergeChanged
            case "group_add": .groupAdd
            case "group_remove": .groupRemove
            case "mandrill_sent": .mandrillSent
            case "mandrill_opened": .mandrillOpened
            case "mandrill_clicked": .mandrillClicked
            case "mandrill_any": .mandrillAny
            case "api": .api
            case "goal": .goal
            case "annual": .annual
            case "birthday": .birthday
            case "date": .date
            case "date_added": .dateAdded
            case "tag_add": .tagAdd
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .previousCampaignSent: "previous_campaign_sent"
        case .previousCampaignOpened: "previous_campaign_opened"
        case .previousCampaignNotOpened: "previous_campaign_not_opened"
        case .previousCampaignClickedAny: "previous_campaign_clicked_any"
        case .previousCampaignNotClickedAny: "previous_campaign_not_clicked_any"
        case .previousCampaignSpecificClicked: "previous_campaign_specific_clicked"
        case .ecommBoughtAny: "ecomm_bought_any"
        case .ecommBoughtProduct: "ecomm_bought_product"
        case .ecommBoughtCategory: "ecomm_bought_category"
        case .ecommNotBoughtAny: "ecomm_not_bought_any"
        case .ecommAbandonedCart: "ecomm_abandoned_cart"
        case .campaignSent: "campaign_sent"
        case .openedEmail: "opened_email"
        case .notOpenedEmail: "not_opened_email"
        case .clickedEmail: "clicked_email"
        case .notClickedEmail: "not_clicked_email"
        case .campaignSpecificClicked: "campaign_specific_clicked"
        case .manual: "manual"
        case .signup: "signup"
        case .mergeChanged: "merge_changed"
        case .groupAdd: "group_add"
        case .groupRemove: "group_remove"
        case .mandrillSent: "mandrill_sent"
        case .mandrillOpened: "mandrill_opened"
        case .mandrillClicked: "mandrill_clicked"
        case .mandrillAny: "mandrill_any"
        case .api: "api"
        case .goal: "goal"
        case .annual: "annual"
        case .birthday: "birthday"
        case .date: "date"
        case .dateAdded: "date_added"
        case .tagAdd: "tag_add"
        case .other(let value): value
        }
    }
}

extension Mailchimp.AutomationWorkflowEmail.Delay.Direction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "before": .before
            case "after": .after
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .before: "before"
        case .after: "after"
        case .other(let value): value
        }
    }
}

extension Mailchimp.AutomationWorkflowEmail.Delay.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "now": .now
            case "day": .day
            case "hour": .hour
            case "week": .week
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .now: "now"
        case .day: "day"
        case .hour: "hour"
        case .week: "week"
        case .other(let value): value
        }
    }
}

extension Mailchimp.AutomationWorkflowEmail.Delay {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case previousCampaignSent
        case previousCampaignOpened
        case previousCampaignNotOpened
        case previousCampaignClickedAny
        case previousCampaignNotClickedAny
        case previousCampaignSpecificClicked
        case ecommBoughtAny
        case ecommBoughtProduct
        case ecommBoughtCategory
        case ecommNotBoughtAny
        case ecommAbandonedCart
        case campaignSent
        case openedEmail
        case notOpenedEmail
        case clickedEmail
        case notClickedEmail
        case campaignSpecificClicked
        case manual
        case signup
        case mergeChanged
        case groupAdd
        case groupRemove
        case mandrillSent
        case mandrillOpened
        case mandrillClicked
        case mandrillAny
        case api
        case goal
        case annual
        case birthday
        case date
        case dateAdded
        case tagAdd
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflowEmail.Delay {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case before
        case after
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflowEmail.Delay {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case now
        case day
        case hour
        case week
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.AimSegment.Op {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.AimSegment {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.AutomationSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.AutomationSegment.Op {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.AutomationSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case automation
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.AutomationSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case started
        case completed
        case notStarted
        case notCompleted
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.PollActivitySegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.PollActivitySegment.Op {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.PollActivitySegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case poll
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.PollActivitySegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case member
        case notmember
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.ConversationSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.ConversationSegment.Op {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.ConversationSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case conversation
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.ConversationSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case member
        case notmember
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.DateSegment.Field {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.DateSegment.Op {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.DateSegment {
    public enum Field: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case timestampOpt
        case infoChanged
        case ecommDate
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.DateSegment {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EmailClientSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EmailClientSegment.Op {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EmailClientSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case emailClient = "email_client"
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EmailClientSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case clientIs
        case clientNot
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.LanguageSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.LanguageSegment.Op {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.LanguageSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case language
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.LanguageSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case not
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.MemberRatingSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.MemberRatingSegment.Op {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.MemberRatingSegment.Value {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.MemberRatingSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rating
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.MemberRatingSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case not
        case greater
        case less
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.MemberRatingSegment {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SignupSourceSegment.ConditionType {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SignupSourceSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SignupSourceSegment.Op {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SignupSourceSegment {
    public enum ConditionType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signupSource = "SignupSource"
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SignupSourceSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case source
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SignupSourceSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sourceIs
        case sourceNot
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SurveyMonkeySegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SurveyMonkeySegment.Op {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SurveyMonkeySegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case surveyMonkey = "survey_monkey"
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SurveyMonkeySegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case started
        case completed
        case notStarted
        case notCompleted
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.VipSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.VipSegment.Op {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.VipSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gmonkey
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.VipSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case member
        case notmember
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.InterestsSegment.Op {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.InterestsSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case interestcontains
        case interestcontainsall
        case interestnotcontains
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EcommerceCategorySegment.Field {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EcommerceCategorySegment.Op {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EcommerceCategorySegment {
    public enum Field: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ecommCat
        case ecommProd
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EcommerceCategorySegment {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EcommerceNumberSegment.Field {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EcommerceNumberSegment.Op {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EcommerceNumberSegment.Value {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EcommerceNumberSegment {
    public enum Field: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ecommSpentAvg
        case ecommOrders
        case ecommProdAll
        case ecommAvgOrd
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EcommerceNumberSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case not
        case greater
        case less
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EcommerceNumberSegment {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EcommercePurchasedSegment.Op {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EcommercePurchasedSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case member
        case notmember
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EcommerceSpentSegment.Field {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EcommerceSpentSegment.Op {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EcommerceSpentSegment.Value {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EcommerceSpentSegment {
    public enum Field: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ecommSpentOne
        case ecommSpentAll
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EcommerceSpentSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case greater
        case less
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EcommerceSpentSegment {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EcommercePurchasedStoreSegment.Op {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EcommercePurchasedStoreSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case not
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.GoalActivitySegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.GoalActivitySegment.Op {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.GoalActivitySegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case goal
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.GoalActivitySegment {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.GoalTimestampSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.GoalTimestampSegment.Op {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.GoalTimestampSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case goalLastVisited = "goal_last_visited"
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.GoalTimestampSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case greater
        case less
        case `is`
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SimilarSubscribersSegmentMemberSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SimilarSubscribersSegmentMemberSegment.Op {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SimilarSubscribersSegmentMemberSegment.Value {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SimilarSubscribersSegmentMemberSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fuzzySegment = "fuzzy_segment"
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SimilarSubscribersSegmentMemberSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fuzzyIs
        case fuzzyNot
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SimilarSubscribersSegmentMemberSegment {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.StaticSegmentMemberSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.StaticSegmentMemberSegment.Op {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.StaticSegmentMemberSegment.Value {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.StaticSegmentMemberSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case staticSegment = "static_segment"
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.StaticSegmentMemberSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case staticIs
        case staticNot
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.StaticSegmentMemberSegment {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.LocationBasedSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.LocationBasedSegment.Op {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.LocationBasedSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ipgeo
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.LocationBasedSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ipgeocountry
        case ipgeonotcountry
        case ipgeostate
        case ipgeonotstate
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.GeolocationSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.GeolocationSegment.Op {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.GeolocationSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ipgeo
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.GeolocationSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ipgeoin
        case ipgeonotin
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.UsZipCodeSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.UsZipCodeSegment.Op {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.UsZipCodeSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ipgeo
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.UsZipCodeSegment {
    public enum Op: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ipgeoinzip
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.UnknownLocationBasedSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.UnknownLocationBasedSegment.Op {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.UnknownLocationBasedSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ipgeo
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.UnknownLocationBasedSegment {
    public enum Op: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ipgeounknown
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.ZipCodeLocationBasedSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.ZipCodeLocationBasedSegment.Op {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.ZipCodeLocationBasedSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ipgeo
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.ZipCodeLocationBasedSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ipgeoiszip
        case ipgeonotzip
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesAgeSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesAgeSegment.Op {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesAgeSegment.Value {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesAgeSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case socialAge = "social_age"
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesAgeSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case not
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesAgeSegment {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _1824
        case _2534
        case _3554
        case _55
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesGenderSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesGenderSegment.Op {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesGenderSegment.Value {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesGenderSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case socialGender = "social_gender"
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesGenderSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case not
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesGenderSegment {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case male
        case female
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesInfluenceSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesInfluenceSegment.Op {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesInfluenceSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case socialInfluence = "social_influence"
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesInfluenceSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case not
        case greater
        case less
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkSegment.Op {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkSegment.Value {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case socialNetwork = "social_network"
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case member
        case notmember
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkSegment {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkFollowSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkFollowSegment.Op {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkFollowSegment.Value {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkFollowSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case socialNetwork = "social_network"
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkFollowSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case follow
        case notfollow
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkFollowSegment {
    public enum Value: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case twitterFollow = "twitter_follow"
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.AddressMergeFieldSegment.Op {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.AddressMergeFieldSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contains
        case notcontain
        case blank
        case blankNot
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.AddressZipMergeFieldSegment.Op {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.AddressZipMergeFieldSegment {
    public enum Op: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case geoin
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.BirthdayMergeFieldSegment.Op {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.BirthdayMergeFieldSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case not
        case blank
        case blankNot
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.DateMergeFieldSegment.Op {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.DateMergeFieldSegment {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.DropdownRadioMergeFieldSegment.Op {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.DropdownRadioMergeFieldSegment {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.TextOrNumberMergeFieldSegment.Op {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.TextOrNumberMergeFieldSegment {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EmailSegment.Field {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EmailSegment.Op {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EmailSegment {
    public enum Field: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case merge0
        case email
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EmailSegment {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.PredictedGenderSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.PredictedGenderSegment.Op {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.PredictedGenderSegment.Value {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.PredictedGenderSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case predictedGender = "predicted_gender"
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.PredictedGenderSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case not
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.PredictedGenderSegment {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case male
        case female
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.PredictedAgeSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.PredictedAgeSegment.Op {
    public var description: String { rawValue }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.PredictedAgeSegment.Value {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.PredictedAgeSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case predictedAgeRange = "predicted_age_range"
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.PredictedAgeSegment {
    public enum Op: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `is`
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.PredictedAgeSegment {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions {
    public static var coder: Mailchimp.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["field"] == .string("ipgeo") && json["op"] == .string("ipgeoinzip") {
                    return .usZipCodeSegment(try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.UsZipCodeSegment.coder.parse(json: json))
                }
                if json.isObject && json["condition_type"] == .string("SignupSource") && json["field"] == .string("source") {
                    return .signupSourceSegment(try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SignupSourceSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("social_network") && json["value"] == .string("twitter_follow") {
                    return .socialProfilesSocialNetworkFollowSegment(
                        try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkFollowSegment.coder.parse(json: json)
                    )
                }
                if json.isObject && json["field"] == .string("predicted_age_range") && json["op"] == .string("is") {
                    return .predictedAgeSegment(try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.PredictedAgeSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("ipgeo") && json["op"] == .string("ipgeounknown") {
                    return .unknownLocationBasedSegment(try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.UnknownLocationBasedSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("ipgeo") {
                    do throws(JSON.Error) {
                        return .geolocationSegment(try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.GeolocationSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["op"] == .string("geoin") {
                    return .addressZipMergeFieldSegment(try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.AddressZipMergeFieldSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("automation") {
                    return .automationSegment(try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.AutomationSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("poll") {
                    return .pollActivitySegment(try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.PollActivitySegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("conversation") {
                    return .conversationSegment(try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.ConversationSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("email_client") {
                    return .emailClientSegment(try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EmailClientSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("language") {
                    return .languageSegment(try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.LanguageSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("rating") {
                    return .memberRatingSegment(try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.MemberRatingSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("survey_monkey") {
                    return .surveyMonkeySegment(try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SurveyMonkeySegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("goal") {
                    return .goalActivitySegment(try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.GoalActivitySegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("goal_last_visited") {
                    return .goalTimestampSegment(try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.GoalTimestampSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("fuzzy_segment") {
                    return .similarSubscribersSegmentMemberSegment(
                        try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SimilarSubscribersSegmentMemberSegment.coder.parse(json: json)
                    )
                }
                if json.isObject && json["field"] == .string("static_segment") {
                    return .staticSegmentMemberSegment(try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.StaticSegmentMemberSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("ipgeo") {
                    do throws(JSON.Error) {
                        return .locationBasedSegment(try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.LocationBasedSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["field"] == .string("ipgeo") {
                    return .zipCodeLocationBasedSegment(try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.ZipCodeLocationBasedSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("social_age") {
                    return .socialProfilesAgeSegment(try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesAgeSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("social_gender") {
                    return .socialProfilesGenderSegment(try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesGenderSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("social_influence") {
                    return .socialProfilesInfluenceSegment(try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesInfluenceSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("social_network") {
                    return .socialProfilesSocialNetworkSegment(try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("predicted_gender") {
                    return .predictedGenderSegment(try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.PredictedGenderSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("gmonkey") {
                    return .vipSegment(try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.VipSegment.coder.parse(json: json))
                }
                if json.isObject && Mailchimp.has(json, ["field", "op", "value"]) {
                    do throws(JSON.Error) {
                        return .dateSegment(try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.DateSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Mailchimp.has(json, ["field", "op", "value"]) {
                    return .ecommerceNumberSegment(try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EcommerceNumberSegment.coder.parse(json: json))
                }
                if json.isObject && Mailchimp.has(json, ["field", "op"]) {
                    do throws(JSON.Error) {
                        return .addressMergeFieldSegment(try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.AddressMergeFieldSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Mailchimp.has(json, ["field", "op"]) {
                    do throws(JSON.Error) {
                        return .birthdayMergeFieldSegment(try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.BirthdayMergeFieldSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Mailchimp.has(json, ["field", "op"]) {
                    do throws(JSON.Error) {
                        return .dateMergeFieldSegment(try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.DateMergeFieldSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Mailchimp.has(json, ["field", "op"]) {
                    do throws(JSON.Error) {
                        return .dropdownRadioMergeFieldSegment(try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.DropdownRadioMergeFieldSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Mailchimp.has(json, ["field", "op"]) {
                    do throws(JSON.Error) {
                        return .textOrNumberMergeFieldSegment(try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.TextOrNumberMergeFieldSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Mailchimp.has(json, ["field", "op"]) {
                    return .emailSegment(try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EmailSegment.coder.parse(json: json))
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .aimSegment(try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.AimSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .interestsSegment(try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.InterestsSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .ecommerceCategorySegment(try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EcommerceCategorySegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .ecommercePurchasedSegment(try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EcommercePurchasedSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .ecommerceSpentSegment(try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EcommerceSpentSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .ecommercePurchasedStoreSegment(try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EcommercePurchasedStoreSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    return .newSubscribersPrebuiltSegment(try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.NewSubscribersPrebuiltSegment.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .aimSegment(let value): try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.AimSegment.coder.json(value)
                case .automationSegment(let value): try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.AutomationSegment.coder.json(value)
                case .pollActivitySegment(let value): try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.PollActivitySegment.coder.json(value)
                case .conversationSegment(let value): try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.ConversationSegment.coder.json(value)
                case .dateSegment(let value): try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.DateSegment.coder.json(value)
                case .emailClientSegment(let value): try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EmailClientSegment.coder.json(value)
                case .languageSegment(let value): try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.LanguageSegment.coder.json(value)
                case .memberRatingSegment(let value): try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.MemberRatingSegment.coder.json(value)
                case .signupSourceSegment(let value): try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SignupSourceSegment.coder.json(value)
                case .surveyMonkeySegment(let value): try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SurveyMonkeySegment.coder.json(value)
                case .vipSegment(let value): try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.VipSegment.coder.json(value)
                case .interestsSegment(let value): try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.InterestsSegment.coder.json(value)
                case .ecommerceCategorySegment(let value): try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EcommerceCategorySegment.coder.json(value)
                case .ecommerceNumberSegment(let value): try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EcommerceNumberSegment.coder.json(value)
                case .ecommercePurchasedSegment(let value): try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EcommercePurchasedSegment.coder.json(value)
                case .ecommerceSpentSegment(let value): try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EcommerceSpentSegment.coder.json(value)
                case .ecommercePurchasedStoreSegment(let value): try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EcommercePurchasedStoreSegment.coder.json(value)
                case .goalActivitySegment(let value): try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.GoalActivitySegment.coder.json(value)
                case .goalTimestampSegment(let value): try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.GoalTimestampSegment.coder.json(value)

                case .similarSubscribersSegmentMemberSegment(let value):
                    try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SimilarSubscribersSegmentMemberSegment.coder.json(value)

                case .staticSegmentMemberSegment(let value): try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.StaticSegmentMemberSegment.coder.json(value)
                case .locationBasedSegment(let value): try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.LocationBasedSegment.coder.json(value)
                case .geolocationSegment(let value): try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.GeolocationSegment.coder.json(value)
                case .usZipCodeSegment(let value): try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.UsZipCodeSegment.coder.json(value)
                case .unknownLocationBasedSegment(let value): try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.UnknownLocationBasedSegment.coder.json(value)
                case .zipCodeLocationBasedSegment(let value): try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.ZipCodeLocationBasedSegment.coder.json(value)
                case .socialProfilesAgeSegment(let value): try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesAgeSegment.coder.json(value)
                case .socialProfilesGenderSegment(let value): try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesGenderSegment.coder.json(value)
                case .socialProfilesInfluenceSegment(let value): try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesInfluenceSegment.coder.json(value)
                case .socialProfilesSocialNetworkSegment(let value): try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkSegment.coder.json(value)

                case .socialProfilesSocialNetworkFollowSegment(let value):
                    try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkFollowSegment.coder.json(value)

                case .addressMergeFieldSegment(let value): try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.AddressMergeFieldSegment.coder.json(value)
                case .addressZipMergeFieldSegment(let value): try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.AddressZipMergeFieldSegment.coder.json(value)
                case .birthdayMergeFieldSegment(let value): try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.BirthdayMergeFieldSegment.coder.json(value)
                case .dateMergeFieldSegment(let value): try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.DateMergeFieldSegment.coder.json(value)
                case .dropdownRadioMergeFieldSegment(let value): try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.DropdownRadioMergeFieldSegment.coder.json(value)
                case .textOrNumberMergeFieldSegment(let value): try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.TextOrNumberMergeFieldSegment.coder.json(value)
                case .emailSegment(let value): try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EmailSegment.coder.json(value)
                case .predictedGenderSegment(let value): try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.PredictedGenderSegment.coder.json(value)
                case .predictedAgeSegment(let value): try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.PredictedAgeSegment.coder.json(value)
                case .newSubscribersPrebuiltSegment(let value): try Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.NewSubscribersPrebuiltSegment.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AimSegment: Hashable, Sendable, JSON.Coded {
        public var conditionType: String?
        public var field: String?
        public var op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.AimSegment.Op?
        public var value: String?

        public init(conditionType: String? = nil, field: String? = nil, op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.AimSegment.Op? = nil, value: String? = nil) {
            self.conditionType = conditionType
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.AutomationSegment.Field
        public var op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.AutomationSegment.Op
        public var value: String
        public var conditionType: String?

        public init(op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.AutomationSegment.Op, value: String, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .automation
        }

        private init(
            field: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.AutomationSegment.Field,
            op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.AutomationSegment.Op,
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PollActivitySegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.PollActivitySegment.Field
        public var op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.PollActivitySegment.Op
        public var value: Double
        public var conditionType: String?

        public init(op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.PollActivitySegment.Op, value: Double, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .poll
        }

        private init(
            field: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.PollActivitySegment.Field,
            op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.PollActivitySegment.Op,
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.ConversationSegment.Field
        public var op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.ConversationSegment.Op
        public var value: String
        public var conditionType: String?

        public init(op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.ConversationSegment.Op, value: String, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .conversation
        }

        private init(
            field: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.ConversationSegment.Field,
            op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.ConversationSegment.Op,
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DateSegment: Hashable, Sendable, JSON.Coded {
        public var field: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.DateSegment.Field
        public var op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.DateSegment.Op
        public var value: String
        public var conditionType: String?
        public var extra: String?

        public init(
            field: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.DateSegment.Field,
            op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.DateSegment.Op,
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailClientSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EmailClientSegment.Field
        public var op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EmailClientSegment.Op
        public var value: String
        public var conditionType: String?

        public init(op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EmailClientSegment.Op, value: String, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .emailClient
        }

        private init(
            field: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EmailClientSegment.Field,
            op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EmailClientSegment.Op,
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LanguageSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.LanguageSegment.Field
        public var op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.LanguageSegment.Op
        public var value: String
        public var conditionType: String?

        public init(op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.LanguageSegment.Op, value: String, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .language
        }

        private init(
            field: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.LanguageSegment.Field,
            op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.LanguageSegment.Op,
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MemberRatingSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.MemberRatingSegment.Field
        public var op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.MemberRatingSegment.Op
        public var value: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.MemberRatingSegment.Value
        public var conditionType: String?

        public init(
            op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.MemberRatingSegment.Op,
            value: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.MemberRatingSegment.Value,
            conditionType: String? = nil
        ) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .rating
        }

        private init(
            field: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.MemberRatingSegment.Field,
            op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.MemberRatingSegment.Op,
            value: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.MemberRatingSegment.Value,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignupSourceSegment: Hashable, Sendable, JSON.Coded {
        public let conditionType: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SignupSourceSegment.ConditionType
        public let field: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SignupSourceSegment.Field
        public var op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SignupSourceSegment.Op
        public var value: String?

        public init(op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SignupSourceSegment.Op, value: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = .signupSource
            self.field = .source
        }

        private init(
            conditionType: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SignupSourceSegment.ConditionType,
            field: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SignupSourceSegment.Field,
            op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SignupSourceSegment.Op,
            value: String?
        ) {
            self.conditionType = conditionType
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SurveyMonkeySegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SurveyMonkeySegment.Field
        public var op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SurveyMonkeySegment.Op
        public var value: String
        public var conditionType: String?

        public init(op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SurveyMonkeySegment.Op, value: String, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .surveyMonkey
        }

        private init(
            field: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SurveyMonkeySegment.Field,
            op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SurveyMonkeySegment.Op,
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VipSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.VipSegment.Field
        public var op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.VipSegment.Op
        public var conditionType: String?

        public init(op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.VipSegment.Op, conditionType: String? = nil) {
            self.op = op
            self.conditionType = conditionType
            self.field = .gmonkey
        }

        private init(
            field: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.VipSegment.Field,
            op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.VipSegment.Op,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InterestsSegment: Hashable, Sendable, JSON.Coded {
        public var conditionType: String?
        public var field: String?
        public var op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.InterestsSegment.Op?
        public var value: [String]?

        public init(conditionType: String? = nil, field: String? = nil, op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.InterestsSegment.Op? = nil, value: [String]? = nil) {
            self.conditionType = conditionType
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EcommerceCategorySegment: Hashable, Sendable, JSON.Coded {
        public var conditionType: String?
        public var field: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EcommerceCategorySegment.Field?
        public var op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EcommerceCategorySegment.Op?
        public var value: String?

        public init(
            conditionType: String? = nil,
            field: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EcommerceCategorySegment.Field? = nil,
            op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EcommerceCategorySegment.Op? = nil,
            value: String? = nil
        ) {
            self.conditionType = conditionType
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EcommerceNumberSegment: Hashable, Sendable, JSON.Coded {
        public var field: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EcommerceNumberSegment.Field
        public var op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EcommerceNumberSegment.Op
        public var value: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EcommerceNumberSegment.Value
        public var conditionType: String?

        public init(
            field: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EcommerceNumberSegment.Field,
            op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EcommerceNumberSegment.Op,
            value: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EcommerceNumberSegment.Value,
            conditionType: String? = nil
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EcommercePurchasedSegment: Hashable, Sendable, JSON.Coded {
        public var conditionType: String?
        public var field: String?
        public var op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EcommercePurchasedSegment.Op?

        public init(conditionType: String? = nil, field: String? = nil, op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EcommercePurchasedSegment.Op? = nil) {
            self.conditionType = conditionType
            self.field = field
            self.op = op
        }
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EcommerceSpentSegment: Hashable, Sendable, JSON.Coded {
        public var conditionType: String?
        public var field: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EcommerceSpentSegment.Field?
        public var op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EcommerceSpentSegment.Op?
        public var value: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EcommerceSpentSegment.Value?

        public init(
            conditionType: String? = nil,
            field: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EcommerceSpentSegment.Field? = nil,
            op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EcommerceSpentSegment.Op? = nil,
            value: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EcommerceSpentSegment.Value? = nil
        ) {
            self.conditionType = conditionType
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EcommercePurchasedStoreSegment: Hashable, Sendable, JSON.Coded {
        public var conditionType: String?
        public var field: String?
        public var op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EcommercePurchasedStoreSegment.Op?
        public var value: String?

        public init(
            conditionType: String? = nil,
            field: String? = nil,
            op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EcommercePurchasedStoreSegment.Op? = nil,
            value: String? = nil
        ) {
            self.conditionType = conditionType
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoalActivitySegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.GoalActivitySegment.Field
        public var op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.GoalActivitySegment.Op
        public var value: String
        public var conditionType: String?

        public init(op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.GoalActivitySegment.Op, value: String, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .goal
        }

        private init(
            field: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.GoalActivitySegment.Field,
            op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.GoalActivitySegment.Op,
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoalTimestampSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.GoalTimestampSegment.Field
        public var op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.GoalTimestampSegment.Op
        public var value: String
        public var conditionType: String?

        public init(op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.GoalTimestampSegment.Op, value: String, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .goalLastVisited
        }

        private init(
            field: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.GoalTimestampSegment.Field,
            op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.GoalTimestampSegment.Op,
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SimilarSubscribersSegmentMemberSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SimilarSubscribersSegmentMemberSegment.Field
        public var op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SimilarSubscribersSegmentMemberSegment.Op
        public var value: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SimilarSubscribersSegmentMemberSegment.Value
        public var conditionType: String?

        public init(
            op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SimilarSubscribersSegmentMemberSegment.Op,
            value: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SimilarSubscribersSegmentMemberSegment.Value,
            conditionType: String? = nil
        ) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .fuzzySegment
        }

        private init(
            field: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SimilarSubscribersSegmentMemberSegment.Field,
            op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SimilarSubscribersSegmentMemberSegment.Op,
            value: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SimilarSubscribersSegmentMemberSegment.Value,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StaticSegmentMemberSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.StaticSegmentMemberSegment.Field
        public var op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.StaticSegmentMemberSegment.Op
        public var value: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.StaticSegmentMemberSegment.Value
        public var conditionType: String?

        public init(
            op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.StaticSegmentMemberSegment.Op,
            value: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.StaticSegmentMemberSegment.Value,
            conditionType: String? = nil
        ) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .staticSegment
        }

        private init(
            field: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.StaticSegmentMemberSegment.Field,
            op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.StaticSegmentMemberSegment.Op,
            value: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.StaticSegmentMemberSegment.Value,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LocationBasedSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.LocationBasedSegment.Field
        public var op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.LocationBasedSegment.Op
        public var value: String
        public var conditionType: String?

        public init(op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.LocationBasedSegment.Op, value: String, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .ipgeo
        }

        private init(
            field: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.LocationBasedSegment.Field,
            op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.LocationBasedSegment.Op,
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GeolocationSegment: Hashable, Sendable, JSON.Coded {
        public var addr: String
        public let field: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.GeolocationSegment.Field
        public var lat: String
        public var lng: String
        public var op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.GeolocationSegment.Op
        public var value: Int64
        public var conditionType: String?

        public init(addr: String, lat: String, lng: String, op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.GeolocationSegment.Op, value: Int64, conditionType: String? = nil) {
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
            field: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.GeolocationSegment.Field,
            lat: String,
            lng: String,
            op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.GeolocationSegment.Op,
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsZipCodeSegment: Hashable, Sendable, JSON.Coded {
        public var extra: Int64
        public let field: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.UsZipCodeSegment.Field
        public let op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.UsZipCodeSegment.Op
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
            field: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.UsZipCodeSegment.Field,
            op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.UsZipCodeSegment.Op,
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnknownLocationBasedSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.UnknownLocationBasedSegment.Field
        public let op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.UnknownLocationBasedSegment.Op
        public var conditionType: String?

        public init(conditionType: String? = nil) {
            self.conditionType = conditionType
            self.field = .ipgeo
            self.op = .ipgeounknown
        }

        private init(
            field: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.UnknownLocationBasedSegment.Field,
            op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.UnknownLocationBasedSegment.Op,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZipCodeLocationBasedSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.ZipCodeLocationBasedSegment.Field
        public var op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.ZipCodeLocationBasedSegment.Op
        public var value: Int64
        public var conditionType: String?

        public init(op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.ZipCodeLocationBasedSegment.Op, value: Int64, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .ipgeo
        }

        private init(
            field: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.ZipCodeLocationBasedSegment.Field,
            op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.ZipCodeLocationBasedSegment.Op,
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SocialProfilesAgeSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesAgeSegment.Field
        public var op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesAgeSegment.Op
        public var value: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesAgeSegment.Value
        public var conditionType: String?

        public init(
            op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesAgeSegment.Op,
            value: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesAgeSegment.Value,
            conditionType: String? = nil
        ) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .socialAge
        }

        private init(
            field: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesAgeSegment.Field,
            op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesAgeSegment.Op,
            value: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesAgeSegment.Value,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SocialProfilesGenderSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesGenderSegment.Field
        public var op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesGenderSegment.Op
        public var value: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesGenderSegment.Value
        public var conditionType: String?

        public init(
            op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesGenderSegment.Op,
            value: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesGenderSegment.Value,
            conditionType: String? = nil
        ) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .socialGender
        }

        private init(
            field: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesGenderSegment.Field,
            op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesGenderSegment.Op,
            value: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesGenderSegment.Value,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SocialProfilesInfluenceSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesInfluenceSegment.Field
        public var op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesInfluenceSegment.Op
        public var value: Double
        public var conditionType: String?

        public init(op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesInfluenceSegment.Op, value: Double, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .socialInfluence
        }

        private init(
            field: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesInfluenceSegment.Field,
            op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesInfluenceSegment.Op,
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SocialProfilesSocialNetworkSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkSegment.Field
        public var op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkSegment.Op
        public var value: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkSegment.Value
        public var conditionType: String?

        public init(
            op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkSegment.Op,
            value: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkSegment.Value,
            conditionType: String? = nil
        ) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .socialNetwork
        }

        private init(
            field: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkSegment.Field,
            op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkSegment.Op,
            value: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkSegment.Value,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SocialProfilesSocialNetworkFollowSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkFollowSegment.Field
        public var op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkFollowSegment.Op
        public let value: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkFollowSegment.Value
        public var conditionType: String?

        public init(op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkFollowSegment.Op, conditionType: String? = nil) {
            self.op = op
            self.conditionType = conditionType
            self.field = .socialNetwork
            self.value = .twitterFollow
        }

        private init(
            field: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkFollowSegment.Field,
            op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkFollowSegment.Op,
            value: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkFollowSegment.Value,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddressMergeFieldSegment: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.AddressMergeFieldSegment.Op
        public var conditionType: String?
        public var value: String?

        public init(field: String, op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.AddressMergeFieldSegment.Op, conditionType: String? = nil, value: String? = nil) {
            self.field = field
            self.op = op
            self.conditionType = conditionType
            self.value = value
        }
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddressZipMergeFieldSegment: Hashable, Sendable, JSON.Coded {
        public var extra: String
        public var field: String
        public let op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.AddressZipMergeFieldSegment.Op
        public var value: String
        public var conditionType: String?

        public init(extra: String, field: String, value: String, conditionType: String? = nil) {
            self.extra = extra
            self.field = field
            self.value = value
            self.conditionType = conditionType
            self.op = .geoin
        }

        private init(extra: String, field: String, op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.AddressZipMergeFieldSegment.Op, value: String, conditionType: String?) {
            self.extra = extra
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BirthdayMergeFieldSegment: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.BirthdayMergeFieldSegment.Op
        public var conditionType: String?
        public var value: String?

        public init(field: String, op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.BirthdayMergeFieldSegment.Op, conditionType: String? = nil, value: String? = nil) {
            self.field = field
            self.op = op
            self.conditionType = conditionType
            self.value = value
        }
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DateMergeFieldSegment: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.DateMergeFieldSegment.Op
        public var conditionType: String?
        public var value: String?

        public init(field: String, op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.DateMergeFieldSegment.Op, conditionType: String? = nil, value: String? = nil) {
            self.field = field
            self.op = op
            self.conditionType = conditionType
            self.value = value
        }
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DropdownRadioMergeFieldSegment: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.DropdownRadioMergeFieldSegment.Op
        public var conditionType: String?
        public var value: String?

        public init(field: String, op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.DropdownRadioMergeFieldSegment.Op, conditionType: String? = nil, value: String? = nil) {
            self.field = field
            self.op = op
            self.conditionType = conditionType
            self.value = value
        }
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextOrNumberMergeFieldSegment: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.TextOrNumberMergeFieldSegment.Op
        public var conditionType: String?
        public var value: String?

        public init(field: String, op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.TextOrNumberMergeFieldSegment.Op, conditionType: String? = nil, value: String? = nil) {
            self.field = field
            self.op = op
            self.conditionType = conditionType
            self.value = value
        }
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSegment: Hashable, Sendable, JSON.Coded {
        public var field: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EmailSegment.Field
        public var op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EmailSegment.Op
        public var conditionType: String?
        public var value: String?

        public init(
            field: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EmailSegment.Field,
            op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EmailSegment.Op,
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PredictedGenderSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.PredictedGenderSegment.Field
        public var op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.PredictedGenderSegment.Op
        public var value: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.PredictedGenderSegment.Value
        public var conditionType: String?

        public init(
            op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.PredictedGenderSegment.Op,
            value: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.PredictedGenderSegment.Value,
            conditionType: String? = nil
        ) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .predictedGender
        }

        private init(
            field: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.PredictedGenderSegment.Field,
            op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.PredictedGenderSegment.Op,
            value: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.PredictedGenderSegment.Value,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PredictedAgeSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.PredictedAgeSegment.Field
        public let op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.PredictedAgeSegment.Op
        public var value: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.PredictedAgeSegment.Value
        public var conditionType: String?

        public init(value: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.PredictedAgeSegment.Value, conditionType: String? = nil) {
            self.value = value
            self.conditionType = conditionType
            self.field = .predictedAgeRange
            self.op = .`is`
        }

        private init(
            field: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.PredictedAgeSegment.Field,
            op: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.PredictedAgeSegment.Op,
            value: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.PredictedAgeSegment.Value,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Match {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.SavedSegmentId {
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

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts {
    public enum Conditions: Hashable, Sendable, JSON.Coded {
        indirect case aimSegment(Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.AimSegment)
        indirect case automationSegment(Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.AutomationSegment)
        indirect case pollActivitySegment(Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.PollActivitySegment)
        indirect case conversationSegment(Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.ConversationSegment)
        indirect case dateSegment(Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.DateSegment)
        indirect case emailClientSegment(Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EmailClientSegment)
        indirect case languageSegment(Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.LanguageSegment)
        indirect case memberRatingSegment(Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.MemberRatingSegment)
        indirect case signupSourceSegment(Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SignupSourceSegment)
        indirect case surveyMonkeySegment(Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SurveyMonkeySegment)
        indirect case vipSegment(Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.VipSegment)
        indirect case interestsSegment(Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.InterestsSegment)
        indirect case ecommerceCategorySegment(Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EcommerceCategorySegment)
        indirect case ecommerceNumberSegment(Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EcommerceNumberSegment)
        indirect case ecommercePurchasedSegment(Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EcommercePurchasedSegment)
        indirect case ecommerceSpentSegment(Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EcommerceSpentSegment)
        indirect case ecommercePurchasedStoreSegment(Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EcommercePurchasedStoreSegment)
        indirect case goalActivitySegment(Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.GoalActivitySegment)
        indirect case goalTimestampSegment(Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.GoalTimestampSegment)
        indirect case similarSubscribersSegmentMemberSegment(Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SimilarSubscribersSegmentMemberSegment)
        indirect case staticSegmentMemberSegment(Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.StaticSegmentMemberSegment)
        indirect case locationBasedSegment(Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.LocationBasedSegment)
        indirect case geolocationSegment(Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.GeolocationSegment)
        indirect case usZipCodeSegment(Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.UsZipCodeSegment)
        indirect case unknownLocationBasedSegment(Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.UnknownLocationBasedSegment)
        indirect case zipCodeLocationBasedSegment(Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.ZipCodeLocationBasedSegment)
        indirect case socialProfilesAgeSegment(Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesAgeSegment)
        indirect case socialProfilesGenderSegment(Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesGenderSegment)
        indirect case socialProfilesInfluenceSegment(Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesInfluenceSegment)
        indirect case socialProfilesSocialNetworkSegment(Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkSegment)
        indirect case socialProfilesSocialNetworkFollowSegment(Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.SocialProfilesSocialNetworkFollowSegment)
        indirect case addressMergeFieldSegment(Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.AddressMergeFieldSegment)
        indirect case addressZipMergeFieldSegment(Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.AddressZipMergeFieldSegment)
        indirect case birthdayMergeFieldSegment(Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.BirthdayMergeFieldSegment)
        indirect case dateMergeFieldSegment(Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.DateMergeFieldSegment)
        indirect case dropdownRadioMergeFieldSegment(Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.DropdownRadioMergeFieldSegment)
        indirect case textOrNumberMergeFieldSegment(Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.TextOrNumberMergeFieldSegment)
        indirect case emailSegment(Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.EmailSegment)
        indirect case predictedGenderSegment(Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.PredictedGenderSegment)
        indirect case predictedAgeSegment(Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.PredictedAgeSegment)
        indirect case newSubscribersPrebuiltSegment(Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions.NewSubscribersPrebuiltSegment)
        case other(JSON)
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts {
    public enum Match: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case any
        case all
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts {
    public enum SavedSegmentId: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case text(String)
        case other(JSON)
    }
}

extension Mailchimp.AutomationWorkflowEmail.Recipients {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SegmentOpts: Hashable, Sendable, JSON.Coded {
        public var conditions: [Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions]?
        public var match: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Match?
        public var prebuiltSegmentId: String?
        public var savedSegmentId: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.SavedSegmentId?

        public init(
            conditions: [Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Conditions]? = nil,
            match: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.Match? = nil,
            prebuiltSegmentId: String? = nil,
            savedSegmentId: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts.SavedSegmentId? = nil
        ) {
            self.conditions = conditions
            self.match = match
            self.prebuiltSegmentId = prebuiltSegmentId
            self.savedSegmentId = savedSegmentId
        }
    }
}

extension Mailchimp.AutomationWorkflowEmail.Status {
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

extension Mailchimp.AutomationWorkflowEmail.Tracking {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Capsule: Hashable, Sendable, JSON.Coded {
        public var notes: Bool?

        public init(notes: Bool? = nil) {
            self.notes = notes
        }
    }
}

extension Mailchimp.AutomationWorkflowEmail.Tracking {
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

extension Mailchimp.AutomationWorkflowEmail.TriggerSettings.Runtime.Days {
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

extension Mailchimp.AutomationWorkflowEmail.TriggerSettings.Runtime.Hours.TypeValue {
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

extension Mailchimp.AutomationWorkflowEmail.TriggerSettings.Runtime.Hours {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sendAsap
        case sendBetween
        case sendAt
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflowEmail.TriggerSettings.Runtime {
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

extension Mailchimp.AutomationWorkflowEmail.TriggerSettings.Runtime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Hours: Hashable, Sendable, JSON.Coded {
        public var type: Mailchimp.AutomationWorkflowEmail.TriggerSettings.Runtime.Hours.TypeValue

        public init(type: Mailchimp.AutomationWorkflowEmail.TriggerSettings.Runtime.Hours.TypeValue) {
            self.type = type
        }
    }
}

extension Mailchimp.AutomationWorkflowEmail.TriggerSettings.WorkflowType {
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

extension Mailchimp.AutomationWorkflowEmail.TriggerSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Runtime: Hashable, Sendable, JSON.Coded {
        public var days: [Mailchimp.AutomationWorkflowEmail.TriggerSettings.Runtime.Days]?
        public var hours: Mailchimp.AutomationWorkflowEmail.TriggerSettings.Runtime.Hours?

        public init(days: [Mailchimp.AutomationWorkflowEmail.TriggerSettings.Runtime.Days]? = nil, hours: Mailchimp.AutomationWorkflowEmail.TriggerSettings.Runtime.Hours? = nil) {
            self.days = days
            self.hours = hours
        }
    }
}

extension Mailchimp.AutomationWorkflowEmail.TriggerSettings {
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

extension Mailchimp.AutomationWorkflowEmail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: Mailchimp.AutomationWorkflowEmail.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: Mailchimp.AutomationWorkflowEmail.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension Mailchimp.AutomationWorkflowEmail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delay: Hashable, Sendable, JSON.Coded {
        public var action: Mailchimp.AutomationWorkflowEmail.Delay.Action?
        public var actionDescription: String?
        public var amount: Int64?
        public var direction: Mailchimp.AutomationWorkflowEmail.Delay.Direction?
        public var fullDescription: String?
        public var type: Mailchimp.AutomationWorkflowEmail.Delay.TypeValue?

        public init(
            action: Mailchimp.AutomationWorkflowEmail.Delay.Action? = nil,
            actionDescription: String? = nil,
            amount: Int64? = nil,
            direction: Mailchimp.AutomationWorkflowEmail.Delay.Direction? = nil,
            fullDescription: String? = nil,
            type: Mailchimp.AutomationWorkflowEmail.Delay.TypeValue? = nil
        ) {
            self.action = action
            self.actionDescription = actionDescription
            self.amount = amount
            self.direction = direction
            self.fullDescription = fullDescription
            self.type = type
        }
    }
}

extension Mailchimp.AutomationWorkflowEmail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Recipients: Hashable, Sendable, JSON.Coded {
        public var listId: String?
        public var listIsActive: Bool?
        public var listName: String?
        public var recipientCount: Int64?
        public var segmentOpts: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts?
        public var segmentText: String?

        public init(
            listId: String? = nil,
            listIsActive: Bool? = nil,
            listName: String? = nil,
            recipientCount: Int64? = nil,
            segmentOpts: Mailchimp.AutomationWorkflowEmail.Recipients.SegmentOpts? = nil,
            segmentText: String? = nil
        ) {
            self.listId = listId
            self.listIsActive = listIsActive
            self.listName = listName
            self.recipientCount = recipientCount
            self.segmentOpts = segmentOpts
            self.segmentText = segmentText
        }
    }
}

extension Mailchimp.AutomationWorkflowEmail {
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

extension Mailchimp.AutomationWorkflowEmail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        public var authenticate: Bool?
        public var autoFbPost: [String]?
        public var autoFooter: Bool?
        public var autoTweet: Bool?
        public var dragAndDrop: Bool?
        public var fbComments: Bool?
        public var fromName: String?
        public var inlineCss: Bool?
        public var previewText: String?
        public var replyTo: String?
        public var subjectLine: String?
        public var templateId: Int64?
        public var title: String?

        public init(
            authenticate: Bool? = nil,
            autoFbPost: [String]? = nil,
            autoFooter: Bool? = nil,
            autoTweet: Bool? = nil,
            dragAndDrop: Bool? = nil,
            fbComments: Bool? = nil,
            fromName: String? = nil,
            inlineCss: Bool? = nil,
            previewText: String? = nil,
            replyTo: String? = nil,
            subjectLine: String? = nil,
            templateId: Int64? = nil,
            title: String? = nil
        ) {
            self.authenticate = authenticate
            self.autoFbPost = autoFbPost
            self.autoFooter = autoFooter
            self.autoTweet = autoTweet
            self.dragAndDrop = dragAndDrop
            self.fbComments = fbComments
            self.fromName = fromName
            self.inlineCss = inlineCss
            self.previewText = previewText
            self.replyTo = replyTo
            self.subjectLine = subjectLine
            self.templateId = templateId
            self.title = title
        }
    }
}

extension Mailchimp.AutomationWorkflowEmail {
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

extension Mailchimp.AutomationWorkflowEmail {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case save
        case paused
        case sending
        case other(String)
    }
}

extension Mailchimp.AutomationWorkflowEmail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tracking: Hashable, Sendable, JSON.Coded {
        public var capsule: Mailchimp.AutomationWorkflowEmail.Tracking.Capsule?
        public var clicktale: String?
        public var ecomm360: Bool?
        public var goalTracking: Bool?
        public var googleAnalytics: String?
        public var htmlClicks: Bool?
        public var opens: Bool?
        public var salesforce: Mailchimp.AutomationWorkflowEmail.Tracking.Salesforce?
        public var textClicks: Bool?

        public init(
            capsule: Mailchimp.AutomationWorkflowEmail.Tracking.Capsule? = nil,
            clicktale: String? = nil,
            ecomm360: Bool? = nil,
            goalTracking: Bool? = nil,
            googleAnalytics: String? = nil,
            htmlClicks: Bool? = nil,
            opens: Bool? = nil,
            salesforce: Mailchimp.AutomationWorkflowEmail.Tracking.Salesforce? = nil,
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

extension Mailchimp.AutomationWorkflowEmail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TriggerSettings: Hashable, Sendable, JSON.Coded {
        public var workflowType: Mailchimp.AutomationWorkflowEmail.TriggerSettings.WorkflowType
        public var runtime: Mailchimp.AutomationWorkflowEmail.TriggerSettings.Runtime?
        public var workflowEmailsCount: Int64?
        public var workflowTitle: String?

        public init(
            workflowType: Mailchimp.AutomationWorkflowEmail.TriggerSettings.WorkflowType,
            runtime: Mailchimp.AutomationWorkflowEmail.TriggerSettings.Runtime? = nil,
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
