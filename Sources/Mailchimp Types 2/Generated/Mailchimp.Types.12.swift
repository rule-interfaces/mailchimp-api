public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Mailchimp_Publications
public import Mailchimp_Types_1

extension Mailchimp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [Mailchimp.List.Links]?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: Int64?
        public var listId: String?
        public var memberCount: Int64?
        public var name: String?
        public var options: Mailchimp.List.Options?
        public var type: Mailchimp.List.TypeValue?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            links: [Mailchimp.List.Links]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: Int64? = nil,
            listId: String? = nil,
            memberCount: Int64? = nil,
            name: String? = nil,
            options: Mailchimp.List.Options? = nil,
            type: Mailchimp.List.TypeValue? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.links = links
            self.createdAt = createdAt
            self.id = id
            self.listId = listId
            self.memberCount = memberCount
            self.name = name
            self.options = options
            self.type = type
            self.updatedAt = updatedAt
        }
    }
}

extension Mailchimp.List.Links.Method {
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

extension Mailchimp.List.Links {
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

extension Mailchimp.List.Options.Conditions.AimSegment.Op {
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

extension Mailchimp.List.Options.Conditions.AimSegment {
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

extension Mailchimp.List.Options.Conditions.AutomationSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.List.Options.Conditions.AutomationSegment.Op {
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

extension Mailchimp.List.Options.Conditions.AutomationSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case automation
    }
}

extension Mailchimp.List.Options.Conditions.AutomationSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case started
        case completed
        case notStarted
        case notCompleted
        case other(String)
    }
}

extension Mailchimp.List.Options.Conditions.PollActivitySegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.List.Options.Conditions.PollActivitySegment.Op {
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

extension Mailchimp.List.Options.Conditions.PollActivitySegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case poll
    }
}

extension Mailchimp.List.Options.Conditions.PollActivitySegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case member
        case notmember
        case other(String)
    }
}

extension Mailchimp.List.Options.Conditions.ConversationSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.List.Options.Conditions.ConversationSegment.Op {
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

extension Mailchimp.List.Options.Conditions.ConversationSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case conversation
    }
}

extension Mailchimp.List.Options.Conditions.ConversationSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case member
        case notmember
        case other(String)
    }
}

extension Mailchimp.List.Options.Conditions.DateSegment.Field {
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

extension Mailchimp.List.Options.Conditions.DateSegment.Op {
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

extension Mailchimp.List.Options.Conditions.DateSegment {
    public enum Field: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case timestampOpt
        case infoChanged
        case ecommDate
        case other(String)
    }
}

extension Mailchimp.List.Options.Conditions.DateSegment {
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

extension Mailchimp.List.Options.Conditions.EmailClientSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.List.Options.Conditions.EmailClientSegment.Op {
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

extension Mailchimp.List.Options.Conditions.EmailClientSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case emailClient = "email_client"
    }
}

extension Mailchimp.List.Options.Conditions.EmailClientSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case clientIs
        case clientNot
        case other(String)
    }
}

extension Mailchimp.List.Options.Conditions.LanguageSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.List.Options.Conditions.LanguageSegment.Op {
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

extension Mailchimp.List.Options.Conditions.LanguageSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case language
    }
}

extension Mailchimp.List.Options.Conditions.LanguageSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case not
        case other(String)
    }
}

extension Mailchimp.List.Options.Conditions.MemberRatingSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.List.Options.Conditions.MemberRatingSegment.Op {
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

extension Mailchimp.List.Options.Conditions.MemberRatingSegment.Value {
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

extension Mailchimp.List.Options.Conditions.MemberRatingSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rating
    }
}

extension Mailchimp.List.Options.Conditions.MemberRatingSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case not
        case greater
        case less
        case other(String)
    }
}

extension Mailchimp.List.Options.Conditions.MemberRatingSegment {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension Mailchimp.List.Options.Conditions.SignupSourceSegment.ConditionType {
    public var description: String { rawValue }
}

extension Mailchimp.List.Options.Conditions.SignupSourceSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.List.Options.Conditions.SignupSourceSegment.Op {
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

extension Mailchimp.List.Options.Conditions.SignupSourceSegment {
    public enum ConditionType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signupSource = "SignupSource"
    }
}

extension Mailchimp.List.Options.Conditions.SignupSourceSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case source
    }
}

extension Mailchimp.List.Options.Conditions.SignupSourceSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sourceIs
        case sourceNot
        case other(String)
    }
}

extension Mailchimp.List.Options.Conditions.SurveyMonkeySegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.List.Options.Conditions.SurveyMonkeySegment.Op {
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

extension Mailchimp.List.Options.Conditions.SurveyMonkeySegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case surveyMonkey = "survey_monkey"
    }
}

extension Mailchimp.List.Options.Conditions.SurveyMonkeySegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case started
        case completed
        case notStarted
        case notCompleted
        case other(String)
    }
}

extension Mailchimp.List.Options.Conditions.VipSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.List.Options.Conditions.VipSegment.Op {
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

extension Mailchimp.List.Options.Conditions.VipSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gmonkey
    }
}

extension Mailchimp.List.Options.Conditions.VipSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case member
        case notmember
        case other(String)
    }
}

extension Mailchimp.List.Options.Conditions.InterestsSegment.Op {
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

extension Mailchimp.List.Options.Conditions.InterestsSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case interestcontains
        case interestcontainsall
        case interestnotcontains
        case other(String)
    }
}

extension Mailchimp.List.Options.Conditions.EcommerceCategorySegment.Field {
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

extension Mailchimp.List.Options.Conditions.EcommerceCategorySegment.Op {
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

extension Mailchimp.List.Options.Conditions.EcommerceCategorySegment {
    public enum Field: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ecommCat
        case ecommProd
        case other(String)
    }
}

extension Mailchimp.List.Options.Conditions.EcommerceCategorySegment {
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

extension Mailchimp.List.Options.Conditions.EcommerceNumberSegment.Field {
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

extension Mailchimp.List.Options.Conditions.EcommerceNumberSegment.Op {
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

extension Mailchimp.List.Options.Conditions.EcommerceNumberSegment.Value {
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

extension Mailchimp.List.Options.Conditions.EcommerceNumberSegment {
    public enum Field: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ecommSpentAvg
        case ecommOrders
        case ecommProdAll
        case ecommAvgOrd
        case other(String)
    }
}

extension Mailchimp.List.Options.Conditions.EcommerceNumberSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case not
        case greater
        case less
        case other(String)
    }
}

extension Mailchimp.List.Options.Conditions.EcommerceNumberSegment {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension Mailchimp.List.Options.Conditions.EcommercePurchasedSegment.Op {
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

extension Mailchimp.List.Options.Conditions.EcommercePurchasedSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case member
        case notmember
        case other(String)
    }
}

extension Mailchimp.List.Options.Conditions.EcommerceSpentSegment.Field {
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

extension Mailchimp.List.Options.Conditions.EcommerceSpentSegment.Op {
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

extension Mailchimp.List.Options.Conditions.EcommerceSpentSegment.Value {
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

extension Mailchimp.List.Options.Conditions.EcommerceSpentSegment {
    public enum Field: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ecommSpentOne
        case ecommSpentAll
        case other(String)
    }
}

extension Mailchimp.List.Options.Conditions.EcommerceSpentSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case greater
        case less
        case other(String)
    }
}

extension Mailchimp.List.Options.Conditions.EcommerceSpentSegment {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension Mailchimp.List.Options.Conditions.EcommercePurchasedStoreSegment.Op {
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

extension Mailchimp.List.Options.Conditions.EcommercePurchasedStoreSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case not
        case other(String)
    }
}

extension Mailchimp.List.Options.Conditions.GoalActivitySegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.List.Options.Conditions.GoalActivitySegment.Op {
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

extension Mailchimp.List.Options.Conditions.GoalActivitySegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case goal
    }
}

extension Mailchimp.List.Options.Conditions.GoalActivitySegment {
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

extension Mailchimp.List.Options.Conditions.GoalTimestampSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.List.Options.Conditions.GoalTimestampSegment.Op {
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

extension Mailchimp.List.Options.Conditions.GoalTimestampSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case goalLastVisited = "goal_last_visited"
    }
}

extension Mailchimp.List.Options.Conditions.GoalTimestampSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case greater
        case less
        case `is`
        case other(String)
    }
}

extension Mailchimp.List.Options.Conditions.SimilarSubscribersSegmentMemberSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.List.Options.Conditions.SimilarSubscribersSegmentMemberSegment.Op {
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

extension Mailchimp.List.Options.Conditions.SimilarSubscribersSegmentMemberSegment.Value {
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

extension Mailchimp.List.Options.Conditions.SimilarSubscribersSegmentMemberSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fuzzySegment = "fuzzy_segment"
    }
}

extension Mailchimp.List.Options.Conditions.SimilarSubscribersSegmentMemberSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fuzzyIs
        case fuzzyNot
        case other(String)
    }
}

extension Mailchimp.List.Options.Conditions.SimilarSubscribersSegmentMemberSegment {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension Mailchimp.List.Options.Conditions.StaticSegmentMemberSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.List.Options.Conditions.StaticSegmentMemberSegment.Op {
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

extension Mailchimp.List.Options.Conditions.StaticSegmentMemberSegment.Value {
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

extension Mailchimp.List.Options.Conditions.StaticSegmentMemberSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case staticSegment = "static_segment"
    }
}

extension Mailchimp.List.Options.Conditions.StaticSegmentMemberSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case staticIs
        case staticNot
        case other(String)
    }
}

extension Mailchimp.List.Options.Conditions.StaticSegmentMemberSegment {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension Mailchimp.List.Options.Conditions.LocationBasedSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.List.Options.Conditions.LocationBasedSegment.Op {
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

extension Mailchimp.List.Options.Conditions.LocationBasedSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ipgeo
    }
}

extension Mailchimp.List.Options.Conditions.LocationBasedSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ipgeocountry
        case ipgeonotcountry
        case ipgeostate
        case ipgeonotstate
        case other(String)
    }
}

extension Mailchimp.List.Options.Conditions.GeolocationSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.List.Options.Conditions.GeolocationSegment.Op {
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

extension Mailchimp.List.Options.Conditions.GeolocationSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ipgeo
    }
}

extension Mailchimp.List.Options.Conditions.GeolocationSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ipgeoin
        case ipgeonotin
        case other(String)
    }
}

extension Mailchimp.List.Options.Conditions.UsZipCodeSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.List.Options.Conditions.UsZipCodeSegment.Op {
    public var description: String { rawValue }
}

extension Mailchimp.List.Options.Conditions.UsZipCodeSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ipgeo
    }
}

extension Mailchimp.List.Options.Conditions.UsZipCodeSegment {
    public enum Op: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ipgeoinzip
    }
}

extension Mailchimp.List.Options.Conditions.UnknownLocationBasedSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.List.Options.Conditions.UnknownLocationBasedSegment.Op {
    public var description: String { rawValue }
}

extension Mailchimp.List.Options.Conditions.UnknownLocationBasedSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ipgeo
    }
}

extension Mailchimp.List.Options.Conditions.UnknownLocationBasedSegment {
    public enum Op: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ipgeounknown
    }
}

extension Mailchimp.List.Options.Conditions.ZipCodeLocationBasedSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.List.Options.Conditions.ZipCodeLocationBasedSegment.Op {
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

extension Mailchimp.List.Options.Conditions.ZipCodeLocationBasedSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ipgeo
    }
}

extension Mailchimp.List.Options.Conditions.ZipCodeLocationBasedSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ipgeoiszip
        case ipgeonotzip
        case other(String)
    }
}

extension Mailchimp.List.Options.Conditions.SocialProfilesAgeSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.List.Options.Conditions.SocialProfilesAgeSegment.Op {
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

extension Mailchimp.List.Options.Conditions.SocialProfilesAgeSegment.Value {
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

extension Mailchimp.List.Options.Conditions.SocialProfilesAgeSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case socialAge = "social_age"
    }
}

extension Mailchimp.List.Options.Conditions.SocialProfilesAgeSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case not
        case other(String)
    }
}

extension Mailchimp.List.Options.Conditions.SocialProfilesAgeSegment {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _1824
        case _2534
        case _3554
        case _55
        case other(String)
    }
}

extension Mailchimp.List.Options.Conditions.SocialProfilesGenderSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.List.Options.Conditions.SocialProfilesGenderSegment.Op {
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

extension Mailchimp.List.Options.Conditions.SocialProfilesGenderSegment.Value {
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

extension Mailchimp.List.Options.Conditions.SocialProfilesGenderSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case socialGender = "social_gender"
    }
}

extension Mailchimp.List.Options.Conditions.SocialProfilesGenderSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case not
        case other(String)
    }
}

extension Mailchimp.List.Options.Conditions.SocialProfilesGenderSegment {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case male
        case female
        case other(String)
    }
}

extension Mailchimp.List.Options.Conditions.SocialProfilesInfluenceSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.List.Options.Conditions.SocialProfilesInfluenceSegment.Op {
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

extension Mailchimp.List.Options.Conditions.SocialProfilesInfluenceSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case socialInfluence = "social_influence"
    }
}

extension Mailchimp.List.Options.Conditions.SocialProfilesInfluenceSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case not
        case greater
        case less
        case other(String)
    }
}

extension Mailchimp.List.Options.Conditions.SocialProfilesSocialNetworkSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.List.Options.Conditions.SocialProfilesSocialNetworkSegment.Op {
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

extension Mailchimp.List.Options.Conditions.SocialProfilesSocialNetworkSegment.Value {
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

extension Mailchimp.List.Options.Conditions.SocialProfilesSocialNetworkSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case socialNetwork = "social_network"
    }
}

extension Mailchimp.List.Options.Conditions.SocialProfilesSocialNetworkSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case member
        case notmember
        case other(String)
    }
}

extension Mailchimp.List.Options.Conditions.SocialProfilesSocialNetworkSegment {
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

extension Mailchimp.List.Options.Conditions.SocialProfilesSocialNetworkFollowSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.List.Options.Conditions.SocialProfilesSocialNetworkFollowSegment.Op {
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

extension Mailchimp.List.Options.Conditions.SocialProfilesSocialNetworkFollowSegment.Value {
    public var description: String { rawValue }
}

extension Mailchimp.List.Options.Conditions.SocialProfilesSocialNetworkFollowSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case socialNetwork = "social_network"
    }
}

extension Mailchimp.List.Options.Conditions.SocialProfilesSocialNetworkFollowSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case follow
        case notfollow
        case other(String)
    }
}

extension Mailchimp.List.Options.Conditions.SocialProfilesSocialNetworkFollowSegment {
    public enum Value: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case twitterFollow = "twitter_follow"
    }
}

extension Mailchimp.List.Options.Conditions.AddressMergeFieldSegment.Op {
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

extension Mailchimp.List.Options.Conditions.AddressMergeFieldSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contains
        case notcontain
        case blank
        case blankNot
        case other(String)
    }
}

extension Mailchimp.List.Options.Conditions.AddressZipMergeFieldSegment.Op {
    public var description: String { rawValue }
}

extension Mailchimp.List.Options.Conditions.AddressZipMergeFieldSegment {
    public enum Op: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case geoin
    }
}

extension Mailchimp.List.Options.Conditions.BirthdayMergeFieldSegment.Op {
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

extension Mailchimp.List.Options.Conditions.BirthdayMergeFieldSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case not
        case blank
        case blankNot
        case other(String)
    }
}

extension Mailchimp.List.Options.Conditions.DateMergeFieldSegment.Op {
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

extension Mailchimp.List.Options.Conditions.DateMergeFieldSegment {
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

extension Mailchimp.List.Options.Conditions.DropdownRadioMergeFieldSegment.Op {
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

extension Mailchimp.List.Options.Conditions.DropdownRadioMergeFieldSegment {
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

extension Mailchimp.List.Options.Conditions.TextOrNumberMergeFieldSegment.Op {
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

extension Mailchimp.List.Options.Conditions.TextOrNumberMergeFieldSegment {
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

extension Mailchimp.List.Options.Conditions.EmailSegment.Field {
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

extension Mailchimp.List.Options.Conditions.EmailSegment.Op {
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

extension Mailchimp.List.Options.Conditions.EmailSegment {
    public enum Field: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case merge0
        case email
        case other(String)
    }
}

extension Mailchimp.List.Options.Conditions.EmailSegment {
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

extension Mailchimp.List.Options.Conditions.PredictedGenderSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.List.Options.Conditions.PredictedGenderSegment.Op {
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

extension Mailchimp.List.Options.Conditions.PredictedGenderSegment.Value {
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

extension Mailchimp.List.Options.Conditions.PredictedGenderSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case predictedGender = "predicted_gender"
    }
}

extension Mailchimp.List.Options.Conditions.PredictedGenderSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case not
        case other(String)
    }
}

extension Mailchimp.List.Options.Conditions.PredictedGenderSegment {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case male
        case female
        case other(String)
    }
}

extension Mailchimp.List.Options.Conditions.PredictedAgeSegment.Field {
    public var description: String { rawValue }
}

extension Mailchimp.List.Options.Conditions.PredictedAgeSegment.Op {
    public var description: String { rawValue }
}

extension Mailchimp.List.Options.Conditions.PredictedAgeSegment.Value {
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

extension Mailchimp.List.Options.Conditions.PredictedAgeSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case predictedAgeRange = "predicted_age_range"
    }
}

extension Mailchimp.List.Options.Conditions.PredictedAgeSegment {
    public enum Op: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `is`
    }
}

extension Mailchimp.List.Options.Conditions.PredictedAgeSegment {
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

extension Mailchimp.List.Options.Conditions {
    public static var coder: Mailchimp.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["field"] == .string("ipgeo") && json["op"] == .string("ipgeoinzip") {
                    return .usZipCodeSegment(try Mailchimp.List.Options.Conditions.UsZipCodeSegment.coder.parse(json: json))
                }
                if json.isObject && json["condition_type"] == .string("SignupSource") && json["field"] == .string("source") {
                    return .signupSourceSegment(try Mailchimp.List.Options.Conditions.SignupSourceSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("social_network") && json["value"] == .string("twitter_follow") {
                    return .socialProfilesSocialNetworkFollowSegment(try Mailchimp.List.Options.Conditions.SocialProfilesSocialNetworkFollowSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("predicted_age_range") && json["op"] == .string("is") {
                    return .predictedAgeSegment(try Mailchimp.List.Options.Conditions.PredictedAgeSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("ipgeo") && json["op"] == .string("ipgeounknown") {
                    return .unknownLocationBasedSegment(try Mailchimp.List.Options.Conditions.UnknownLocationBasedSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("ipgeo") {
                    do throws(JSON.Error) {
                        return .geolocationSegment(try Mailchimp.List.Options.Conditions.GeolocationSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["op"] == .string("geoin") { return .addressZipMergeFieldSegment(try Mailchimp.List.Options.Conditions.AddressZipMergeFieldSegment.coder.parse(json: json)) }
                if json.isObject && json["field"] == .string("automation") { return .automationSegment(try Mailchimp.List.Options.Conditions.AutomationSegment.coder.parse(json: json)) }
                if json.isObject && json["field"] == .string("poll") { return .pollActivitySegment(try Mailchimp.List.Options.Conditions.PollActivitySegment.coder.parse(json: json)) }
                if json.isObject && json["field"] == .string("conversation") { return .conversationSegment(try Mailchimp.List.Options.Conditions.ConversationSegment.coder.parse(json: json)) }
                if json.isObject && json["field"] == .string("email_client") { return .emailClientSegment(try Mailchimp.List.Options.Conditions.EmailClientSegment.coder.parse(json: json)) }
                if json.isObject && json["field"] == .string("language") { return .languageSegment(try Mailchimp.List.Options.Conditions.LanguageSegment.coder.parse(json: json)) }
                if json.isObject && json["field"] == .string("rating") { return .memberRatingSegment(try Mailchimp.List.Options.Conditions.MemberRatingSegment.coder.parse(json: json)) }
                if json.isObject && json["field"] == .string("survey_monkey") { return .surveyMonkeySegment(try Mailchimp.List.Options.Conditions.SurveyMonkeySegment.coder.parse(json: json)) }
                if json.isObject && json["field"] == .string("goal") { return .goalActivitySegment(try Mailchimp.List.Options.Conditions.GoalActivitySegment.coder.parse(json: json)) }
                if json.isObject && json["field"] == .string("goal_last_visited") { return .goalTimestampSegment(try Mailchimp.List.Options.Conditions.GoalTimestampSegment.coder.parse(json: json)) }
                if json.isObject && json["field"] == .string("fuzzy_segment") {
                    return .similarSubscribersSegmentMemberSegment(try Mailchimp.List.Options.Conditions.SimilarSubscribersSegmentMemberSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("static_segment") {
                    return .staticSegmentMemberSegment(try Mailchimp.List.Options.Conditions.StaticSegmentMemberSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("ipgeo") {
                    do throws(JSON.Error) {
                        return .locationBasedSegment(try Mailchimp.List.Options.Conditions.LocationBasedSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["field"] == .string("ipgeo") {
                    return .zipCodeLocationBasedSegment(try Mailchimp.List.Options.Conditions.ZipCodeLocationBasedSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("social_age") { return .socialProfilesAgeSegment(try Mailchimp.List.Options.Conditions.SocialProfilesAgeSegment.coder.parse(json: json)) }
                if json.isObject && json["field"] == .string("social_gender") {
                    return .socialProfilesGenderSegment(try Mailchimp.List.Options.Conditions.SocialProfilesGenderSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("social_influence") {
                    return .socialProfilesInfluenceSegment(try Mailchimp.List.Options.Conditions.SocialProfilesInfluenceSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("social_network") {
                    return .socialProfilesSocialNetworkSegment(try Mailchimp.List.Options.Conditions.SocialProfilesSocialNetworkSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("predicted_gender") {
                    return .predictedGenderSegment(try Mailchimp.List.Options.Conditions.PredictedGenderSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("gmonkey") { return .vipSegment(try Mailchimp.List.Options.Conditions.VipSegment.coder.parse(json: json)) }
                if json.isObject && Mailchimp.has(json, ["field", "op", "value"]) {
                    do throws(JSON.Error) {
                        return .dateSegment(try Mailchimp.List.Options.Conditions.DateSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Mailchimp.has(json, ["field", "op", "value"]) {
                    return .ecommerceNumberSegment(try Mailchimp.List.Options.Conditions.EcommerceNumberSegment.coder.parse(json: json))
                }
                if json.isObject && Mailchimp.has(json, ["field", "op"]) {
                    do throws(JSON.Error) {
                        return .addressMergeFieldSegment(try Mailchimp.List.Options.Conditions.AddressMergeFieldSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Mailchimp.has(json, ["field", "op"]) {
                    do throws(JSON.Error) {
                        return .birthdayMergeFieldSegment(try Mailchimp.List.Options.Conditions.BirthdayMergeFieldSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Mailchimp.has(json, ["field", "op"]) {
                    do throws(JSON.Error) {
                        return .dateMergeFieldSegment(try Mailchimp.List.Options.Conditions.DateMergeFieldSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Mailchimp.has(json, ["field", "op"]) {
                    do throws(JSON.Error) {
                        return .dropdownRadioMergeFieldSegment(try Mailchimp.List.Options.Conditions.DropdownRadioMergeFieldSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Mailchimp.has(json, ["field", "op"]) {
                    do throws(JSON.Error) {
                        return .textOrNumberMergeFieldSegment(try Mailchimp.List.Options.Conditions.TextOrNumberMergeFieldSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Mailchimp.has(json, ["field", "op"]) { return .emailSegment(try Mailchimp.List.Options.Conditions.EmailSegment.coder.parse(json: json)) }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .aimSegment(try Mailchimp.List.Options.Conditions.AimSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .interestsSegment(try Mailchimp.List.Options.Conditions.InterestsSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .ecommerceCategorySegment(try Mailchimp.List.Options.Conditions.EcommerceCategorySegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .ecommercePurchasedSegment(try Mailchimp.List.Options.Conditions.EcommercePurchasedSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .ecommerceSpentSegment(try Mailchimp.List.Options.Conditions.EcommerceSpentSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .ecommercePurchasedStoreSegment(try Mailchimp.List.Options.Conditions.EcommercePurchasedStoreSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .newSubscribersPrebuiltSegment(try Mailchimp.List.Options.Conditions.NewSubscribersPrebuiltSegment.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .aimSegment(let value): try Mailchimp.List.Options.Conditions.AimSegment.coder.json(value)
                case .automationSegment(let value): try Mailchimp.List.Options.Conditions.AutomationSegment.coder.json(value)
                case .pollActivitySegment(let value): try Mailchimp.List.Options.Conditions.PollActivitySegment.coder.json(value)
                case .conversationSegment(let value): try Mailchimp.List.Options.Conditions.ConversationSegment.coder.json(value)
                case .dateSegment(let value): try Mailchimp.List.Options.Conditions.DateSegment.coder.json(value)
                case .emailClientSegment(let value): try Mailchimp.List.Options.Conditions.EmailClientSegment.coder.json(value)
                case .languageSegment(let value): try Mailchimp.List.Options.Conditions.LanguageSegment.coder.json(value)
                case .memberRatingSegment(let value): try Mailchimp.List.Options.Conditions.MemberRatingSegment.coder.json(value)
                case .signupSourceSegment(let value): try Mailchimp.List.Options.Conditions.SignupSourceSegment.coder.json(value)
                case .surveyMonkeySegment(let value): try Mailchimp.List.Options.Conditions.SurveyMonkeySegment.coder.json(value)
                case .vipSegment(let value): try Mailchimp.List.Options.Conditions.VipSegment.coder.json(value)
                case .interestsSegment(let value): try Mailchimp.List.Options.Conditions.InterestsSegment.coder.json(value)
                case .ecommerceCategorySegment(let value): try Mailchimp.List.Options.Conditions.EcommerceCategorySegment.coder.json(value)
                case .ecommerceNumberSegment(let value): try Mailchimp.List.Options.Conditions.EcommerceNumberSegment.coder.json(value)
                case .ecommercePurchasedSegment(let value): try Mailchimp.List.Options.Conditions.EcommercePurchasedSegment.coder.json(value)
                case .ecommerceSpentSegment(let value): try Mailchimp.List.Options.Conditions.EcommerceSpentSegment.coder.json(value)
                case .ecommercePurchasedStoreSegment(let value): try Mailchimp.List.Options.Conditions.EcommercePurchasedStoreSegment.coder.json(value)
                case .goalActivitySegment(let value): try Mailchimp.List.Options.Conditions.GoalActivitySegment.coder.json(value)
                case .goalTimestampSegment(let value): try Mailchimp.List.Options.Conditions.GoalTimestampSegment.coder.json(value)
                case .similarSubscribersSegmentMemberSegment(let value): try Mailchimp.List.Options.Conditions.SimilarSubscribersSegmentMemberSegment.coder.json(value)
                case .staticSegmentMemberSegment(let value): try Mailchimp.List.Options.Conditions.StaticSegmentMemberSegment.coder.json(value)
                case .locationBasedSegment(let value): try Mailchimp.List.Options.Conditions.LocationBasedSegment.coder.json(value)
                case .geolocationSegment(let value): try Mailchimp.List.Options.Conditions.GeolocationSegment.coder.json(value)
                case .usZipCodeSegment(let value): try Mailchimp.List.Options.Conditions.UsZipCodeSegment.coder.json(value)
                case .unknownLocationBasedSegment(let value): try Mailchimp.List.Options.Conditions.UnknownLocationBasedSegment.coder.json(value)
                case .zipCodeLocationBasedSegment(let value): try Mailchimp.List.Options.Conditions.ZipCodeLocationBasedSegment.coder.json(value)
                case .socialProfilesAgeSegment(let value): try Mailchimp.List.Options.Conditions.SocialProfilesAgeSegment.coder.json(value)
                case .socialProfilesGenderSegment(let value): try Mailchimp.List.Options.Conditions.SocialProfilesGenderSegment.coder.json(value)
                case .socialProfilesInfluenceSegment(let value): try Mailchimp.List.Options.Conditions.SocialProfilesInfluenceSegment.coder.json(value)
                case .socialProfilesSocialNetworkSegment(let value): try Mailchimp.List.Options.Conditions.SocialProfilesSocialNetworkSegment.coder.json(value)
                case .socialProfilesSocialNetworkFollowSegment(let value): try Mailchimp.List.Options.Conditions.SocialProfilesSocialNetworkFollowSegment.coder.json(value)
                case .addressMergeFieldSegment(let value): try Mailchimp.List.Options.Conditions.AddressMergeFieldSegment.coder.json(value)
                case .addressZipMergeFieldSegment(let value): try Mailchimp.List.Options.Conditions.AddressZipMergeFieldSegment.coder.json(value)
                case .birthdayMergeFieldSegment(let value): try Mailchimp.List.Options.Conditions.BirthdayMergeFieldSegment.coder.json(value)
                case .dateMergeFieldSegment(let value): try Mailchimp.List.Options.Conditions.DateMergeFieldSegment.coder.json(value)
                case .dropdownRadioMergeFieldSegment(let value): try Mailchimp.List.Options.Conditions.DropdownRadioMergeFieldSegment.coder.json(value)
                case .textOrNumberMergeFieldSegment(let value): try Mailchimp.List.Options.Conditions.TextOrNumberMergeFieldSegment.coder.json(value)
                case .emailSegment(let value): try Mailchimp.List.Options.Conditions.EmailSegment.coder.json(value)
                case .predictedGenderSegment(let value): try Mailchimp.List.Options.Conditions.PredictedGenderSegment.coder.json(value)
                case .predictedAgeSegment(let value): try Mailchimp.List.Options.Conditions.PredictedAgeSegment.coder.json(value)
                case .newSubscribersPrebuiltSegment(let value): try Mailchimp.List.Options.Conditions.NewSubscribersPrebuiltSegment.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Mailchimp.List.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AimSegment: Hashable, Sendable, JSON.Coded {
        public var conditionType: String?
        public var field: String?
        public var op: Mailchimp.List.Options.Conditions.AimSegment.Op?
        public var value: String?

        public init(conditionType: String? = nil, field: String? = nil, op: Mailchimp.List.Options.Conditions.AimSegment.Op? = nil, value: String? = nil) {
            self.conditionType = conditionType
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension Mailchimp.List.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.List.Options.Conditions.AutomationSegment.Field
        public var op: Mailchimp.List.Options.Conditions.AutomationSegment.Op
        public var value: String
        public var conditionType: String?

        public init(op: Mailchimp.List.Options.Conditions.AutomationSegment.Op, value: String, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .automation
        }

        private init(field: Mailchimp.List.Options.Conditions.AutomationSegment.Field, op: Mailchimp.List.Options.Conditions.AutomationSegment.Op, value: String, conditionType: String?) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.List.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PollActivitySegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.List.Options.Conditions.PollActivitySegment.Field
        public var op: Mailchimp.List.Options.Conditions.PollActivitySegment.Op
        public var value: Double
        public var conditionType: String?

        public init(op: Mailchimp.List.Options.Conditions.PollActivitySegment.Op, value: Double, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .poll
        }

        private init(field: Mailchimp.List.Options.Conditions.PollActivitySegment.Field, op: Mailchimp.List.Options.Conditions.PollActivitySegment.Op, value: Double, conditionType: String?) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.List.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.List.Options.Conditions.ConversationSegment.Field
        public var op: Mailchimp.List.Options.Conditions.ConversationSegment.Op
        public var value: String
        public var conditionType: String?

        public init(op: Mailchimp.List.Options.Conditions.ConversationSegment.Op, value: String, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .conversation
        }

        private init(field: Mailchimp.List.Options.Conditions.ConversationSegment.Field, op: Mailchimp.List.Options.Conditions.ConversationSegment.Op, value: String, conditionType: String?) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.List.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DateSegment: Hashable, Sendable, JSON.Coded {
        public var field: Mailchimp.List.Options.Conditions.DateSegment.Field
        public var op: Mailchimp.List.Options.Conditions.DateSegment.Op
        public var value: String
        public var conditionType: String?
        public var extra: String?

        public init(
            field: Mailchimp.List.Options.Conditions.DateSegment.Field,
            op: Mailchimp.List.Options.Conditions.DateSegment.Op,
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

extension Mailchimp.List.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailClientSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.List.Options.Conditions.EmailClientSegment.Field
        public var op: Mailchimp.List.Options.Conditions.EmailClientSegment.Op
        public var value: String
        public var conditionType: String?

        public init(op: Mailchimp.List.Options.Conditions.EmailClientSegment.Op, value: String, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .emailClient
        }

        private init(field: Mailchimp.List.Options.Conditions.EmailClientSegment.Field, op: Mailchimp.List.Options.Conditions.EmailClientSegment.Op, value: String, conditionType: String?) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.List.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LanguageSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.List.Options.Conditions.LanguageSegment.Field
        public var op: Mailchimp.List.Options.Conditions.LanguageSegment.Op
        public var value: String
        public var conditionType: String?

        public init(op: Mailchimp.List.Options.Conditions.LanguageSegment.Op, value: String, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .language
        }

        private init(field: Mailchimp.List.Options.Conditions.LanguageSegment.Field, op: Mailchimp.List.Options.Conditions.LanguageSegment.Op, value: String, conditionType: String?) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.List.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MemberRatingSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.List.Options.Conditions.MemberRatingSegment.Field
        public var op: Mailchimp.List.Options.Conditions.MemberRatingSegment.Op
        public var value: Mailchimp.List.Options.Conditions.MemberRatingSegment.Value
        public var conditionType: String?

        public init(op: Mailchimp.List.Options.Conditions.MemberRatingSegment.Op, value: Mailchimp.List.Options.Conditions.MemberRatingSegment.Value, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .rating
        }

        private init(
            field: Mailchimp.List.Options.Conditions.MemberRatingSegment.Field,
            op: Mailchimp.List.Options.Conditions.MemberRatingSegment.Op,
            value: Mailchimp.List.Options.Conditions.MemberRatingSegment.Value,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.List.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignupSourceSegment: Hashable, Sendable, JSON.Coded {
        public let conditionType: Mailchimp.List.Options.Conditions.SignupSourceSegment.ConditionType
        public let field: Mailchimp.List.Options.Conditions.SignupSourceSegment.Field
        public var op: Mailchimp.List.Options.Conditions.SignupSourceSegment.Op
        public var value: String?

        public init(op: Mailchimp.List.Options.Conditions.SignupSourceSegment.Op, value: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = .signupSource
            self.field = .source
        }

        private init(
            conditionType: Mailchimp.List.Options.Conditions.SignupSourceSegment.ConditionType,
            field: Mailchimp.List.Options.Conditions.SignupSourceSegment.Field,
            op: Mailchimp.List.Options.Conditions.SignupSourceSegment.Op,
            value: String?
        ) {
            self.conditionType = conditionType
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension Mailchimp.List.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SurveyMonkeySegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.List.Options.Conditions.SurveyMonkeySegment.Field
        public var op: Mailchimp.List.Options.Conditions.SurveyMonkeySegment.Op
        public var value: String
        public var conditionType: String?

        public init(op: Mailchimp.List.Options.Conditions.SurveyMonkeySegment.Op, value: String, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .surveyMonkey
        }

        private init(field: Mailchimp.List.Options.Conditions.SurveyMonkeySegment.Field, op: Mailchimp.List.Options.Conditions.SurveyMonkeySegment.Op, value: String, conditionType: String?) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.List.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VipSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.List.Options.Conditions.VipSegment.Field
        public var op: Mailchimp.List.Options.Conditions.VipSegment.Op
        public var conditionType: String?

        public init(op: Mailchimp.List.Options.Conditions.VipSegment.Op, conditionType: String? = nil) {
            self.op = op
            self.conditionType = conditionType
            self.field = .gmonkey
        }

        private init(field: Mailchimp.List.Options.Conditions.VipSegment.Field, op: Mailchimp.List.Options.Conditions.VipSegment.Op, conditionType: String?) {
            self.field = field
            self.op = op
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.List.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InterestsSegment: Hashable, Sendable, JSON.Coded {
        public var conditionType: String?
        public var field: String?
        public var op: Mailchimp.List.Options.Conditions.InterestsSegment.Op?
        public var value: [String]?

        public init(conditionType: String? = nil, field: String? = nil, op: Mailchimp.List.Options.Conditions.InterestsSegment.Op? = nil, value: [String]? = nil) {
            self.conditionType = conditionType
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension Mailchimp.List.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EcommerceCategorySegment: Hashable, Sendable, JSON.Coded {
        public var conditionType: String?
        public var field: Mailchimp.List.Options.Conditions.EcommerceCategorySegment.Field?
        public var op: Mailchimp.List.Options.Conditions.EcommerceCategorySegment.Op?
        public var value: String?

        public init(
            conditionType: String? = nil,
            field: Mailchimp.List.Options.Conditions.EcommerceCategorySegment.Field? = nil,
            op: Mailchimp.List.Options.Conditions.EcommerceCategorySegment.Op? = nil,
            value: String? = nil
        ) {
            self.conditionType = conditionType
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension Mailchimp.List.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EcommerceNumberSegment: Hashable, Sendable, JSON.Coded {
        public var field: Mailchimp.List.Options.Conditions.EcommerceNumberSegment.Field
        public var op: Mailchimp.List.Options.Conditions.EcommerceNumberSegment.Op
        public var value: Mailchimp.List.Options.Conditions.EcommerceNumberSegment.Value
        public var conditionType: String?

        public init(
            field: Mailchimp.List.Options.Conditions.EcommerceNumberSegment.Field,
            op: Mailchimp.List.Options.Conditions.EcommerceNumberSegment.Op,
            value: Mailchimp.List.Options.Conditions.EcommerceNumberSegment.Value,
            conditionType: String? = nil
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.List.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EcommercePurchasedSegment: Hashable, Sendable, JSON.Coded {
        public var conditionType: String?
        public var field: String?
        public var op: Mailchimp.List.Options.Conditions.EcommercePurchasedSegment.Op?

        public init(conditionType: String? = nil, field: String? = nil, op: Mailchimp.List.Options.Conditions.EcommercePurchasedSegment.Op? = nil) {
            self.conditionType = conditionType
            self.field = field
            self.op = op
        }
    }
}

extension Mailchimp.List.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EcommerceSpentSegment: Hashable, Sendable, JSON.Coded {
        public var conditionType: String?
        public var field: Mailchimp.List.Options.Conditions.EcommerceSpentSegment.Field?
        public var op: Mailchimp.List.Options.Conditions.EcommerceSpentSegment.Op?
        public var value: Mailchimp.List.Options.Conditions.EcommerceSpentSegment.Value?

        public init(
            conditionType: String? = nil,
            field: Mailchimp.List.Options.Conditions.EcommerceSpentSegment.Field? = nil,
            op: Mailchimp.List.Options.Conditions.EcommerceSpentSegment.Op? = nil,
            value: Mailchimp.List.Options.Conditions.EcommerceSpentSegment.Value? = nil
        ) {
            self.conditionType = conditionType
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension Mailchimp.List.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EcommercePurchasedStoreSegment: Hashable, Sendable, JSON.Coded {
        public var conditionType: String?
        public var field: String?
        public var op: Mailchimp.List.Options.Conditions.EcommercePurchasedStoreSegment.Op?
        public var value: String?

        public init(conditionType: String? = nil, field: String? = nil, op: Mailchimp.List.Options.Conditions.EcommercePurchasedStoreSegment.Op? = nil, value: String? = nil) {
            self.conditionType = conditionType
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension Mailchimp.List.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoalActivitySegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.List.Options.Conditions.GoalActivitySegment.Field
        public var op: Mailchimp.List.Options.Conditions.GoalActivitySegment.Op
        public var value: String
        public var conditionType: String?

        public init(op: Mailchimp.List.Options.Conditions.GoalActivitySegment.Op, value: String, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .goal
        }

        private init(field: Mailchimp.List.Options.Conditions.GoalActivitySegment.Field, op: Mailchimp.List.Options.Conditions.GoalActivitySegment.Op, value: String, conditionType: String?) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.List.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoalTimestampSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.List.Options.Conditions.GoalTimestampSegment.Field
        public var op: Mailchimp.List.Options.Conditions.GoalTimestampSegment.Op
        public var value: String
        public var conditionType: String?

        public init(op: Mailchimp.List.Options.Conditions.GoalTimestampSegment.Op, value: String, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .goalLastVisited
        }

        private init(field: Mailchimp.List.Options.Conditions.GoalTimestampSegment.Field, op: Mailchimp.List.Options.Conditions.GoalTimestampSegment.Op, value: String, conditionType: String?) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.List.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SimilarSubscribersSegmentMemberSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.List.Options.Conditions.SimilarSubscribersSegmentMemberSegment.Field
        public var op: Mailchimp.List.Options.Conditions.SimilarSubscribersSegmentMemberSegment.Op
        public var value: Mailchimp.List.Options.Conditions.SimilarSubscribersSegmentMemberSegment.Value
        public var conditionType: String?

        public init(
            op: Mailchimp.List.Options.Conditions.SimilarSubscribersSegmentMemberSegment.Op,
            value: Mailchimp.List.Options.Conditions.SimilarSubscribersSegmentMemberSegment.Value,
            conditionType: String? = nil
        ) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .fuzzySegment
        }

        private init(
            field: Mailchimp.List.Options.Conditions.SimilarSubscribersSegmentMemberSegment.Field,
            op: Mailchimp.List.Options.Conditions.SimilarSubscribersSegmentMemberSegment.Op,
            value: Mailchimp.List.Options.Conditions.SimilarSubscribersSegmentMemberSegment.Value,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.List.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StaticSegmentMemberSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.List.Options.Conditions.StaticSegmentMemberSegment.Field
        public var op: Mailchimp.List.Options.Conditions.StaticSegmentMemberSegment.Op
        public var value: Mailchimp.List.Options.Conditions.StaticSegmentMemberSegment.Value
        public var conditionType: String?

        public init(op: Mailchimp.List.Options.Conditions.StaticSegmentMemberSegment.Op, value: Mailchimp.List.Options.Conditions.StaticSegmentMemberSegment.Value, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .staticSegment
        }

        private init(
            field: Mailchimp.List.Options.Conditions.StaticSegmentMemberSegment.Field,
            op: Mailchimp.List.Options.Conditions.StaticSegmentMemberSegment.Op,
            value: Mailchimp.List.Options.Conditions.StaticSegmentMemberSegment.Value,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.List.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LocationBasedSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.List.Options.Conditions.LocationBasedSegment.Field
        public var op: Mailchimp.List.Options.Conditions.LocationBasedSegment.Op
        public var value: String
        public var conditionType: String?

        public init(op: Mailchimp.List.Options.Conditions.LocationBasedSegment.Op, value: String, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .ipgeo
        }

        private init(field: Mailchimp.List.Options.Conditions.LocationBasedSegment.Field, op: Mailchimp.List.Options.Conditions.LocationBasedSegment.Op, value: String, conditionType: String?) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.List.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GeolocationSegment: Hashable, Sendable, JSON.Coded {
        public var addr: String
        public let field: Mailchimp.List.Options.Conditions.GeolocationSegment.Field
        public var lat: String
        public var lng: String
        public var op: Mailchimp.List.Options.Conditions.GeolocationSegment.Op
        public var value: Int64
        public var conditionType: String?

        public init(addr: String, lat: String, lng: String, op: Mailchimp.List.Options.Conditions.GeolocationSegment.Op, value: Int64, conditionType: String? = nil) {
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
            field: Mailchimp.List.Options.Conditions.GeolocationSegment.Field,
            lat: String,
            lng: String,
            op: Mailchimp.List.Options.Conditions.GeolocationSegment.Op,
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

extension Mailchimp.List.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsZipCodeSegment: Hashable, Sendable, JSON.Coded {
        public var extra: Int64
        public let field: Mailchimp.List.Options.Conditions.UsZipCodeSegment.Field
        public let op: Mailchimp.List.Options.Conditions.UsZipCodeSegment.Op
        public var value: Int64
        public var conditionType: String?

        public init(extra: Int64, value: Int64, conditionType: String? = nil) {
            self.extra = extra
            self.value = value
            self.conditionType = conditionType
            self.field = .ipgeo
            self.op = .ipgeoinzip
        }

        private init(extra: Int64, field: Mailchimp.List.Options.Conditions.UsZipCodeSegment.Field, op: Mailchimp.List.Options.Conditions.UsZipCodeSegment.Op, value: Int64, conditionType: String?) {
            self.extra = extra
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.List.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnknownLocationBasedSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.List.Options.Conditions.UnknownLocationBasedSegment.Field
        public let op: Mailchimp.List.Options.Conditions.UnknownLocationBasedSegment.Op
        public var conditionType: String?

        public init(conditionType: String? = nil) {
            self.conditionType = conditionType
            self.field = .ipgeo
            self.op = .ipgeounknown
        }

        private init(field: Mailchimp.List.Options.Conditions.UnknownLocationBasedSegment.Field, op: Mailchimp.List.Options.Conditions.UnknownLocationBasedSegment.Op, conditionType: String?) {
            self.field = field
            self.op = op
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.List.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZipCodeLocationBasedSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.List.Options.Conditions.ZipCodeLocationBasedSegment.Field
        public var op: Mailchimp.List.Options.Conditions.ZipCodeLocationBasedSegment.Op
        public var value: Int64
        public var conditionType: String?

        public init(op: Mailchimp.List.Options.Conditions.ZipCodeLocationBasedSegment.Op, value: Int64, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .ipgeo
        }

        private init(
            field: Mailchimp.List.Options.Conditions.ZipCodeLocationBasedSegment.Field,
            op: Mailchimp.List.Options.Conditions.ZipCodeLocationBasedSegment.Op,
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

extension Mailchimp.List.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SocialProfilesAgeSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.List.Options.Conditions.SocialProfilesAgeSegment.Field
        public var op: Mailchimp.List.Options.Conditions.SocialProfilesAgeSegment.Op
        public var value: Mailchimp.List.Options.Conditions.SocialProfilesAgeSegment.Value
        public var conditionType: String?

        public init(op: Mailchimp.List.Options.Conditions.SocialProfilesAgeSegment.Op, value: Mailchimp.List.Options.Conditions.SocialProfilesAgeSegment.Value, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .socialAge
        }

        private init(
            field: Mailchimp.List.Options.Conditions.SocialProfilesAgeSegment.Field,
            op: Mailchimp.List.Options.Conditions.SocialProfilesAgeSegment.Op,
            value: Mailchimp.List.Options.Conditions.SocialProfilesAgeSegment.Value,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.List.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SocialProfilesGenderSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.List.Options.Conditions.SocialProfilesGenderSegment.Field
        public var op: Mailchimp.List.Options.Conditions.SocialProfilesGenderSegment.Op
        public var value: Mailchimp.List.Options.Conditions.SocialProfilesGenderSegment.Value
        public var conditionType: String?

        public init(op: Mailchimp.List.Options.Conditions.SocialProfilesGenderSegment.Op, value: Mailchimp.List.Options.Conditions.SocialProfilesGenderSegment.Value, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .socialGender
        }

        private init(
            field: Mailchimp.List.Options.Conditions.SocialProfilesGenderSegment.Field,
            op: Mailchimp.List.Options.Conditions.SocialProfilesGenderSegment.Op,
            value: Mailchimp.List.Options.Conditions.SocialProfilesGenderSegment.Value,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.List.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SocialProfilesInfluenceSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.List.Options.Conditions.SocialProfilesInfluenceSegment.Field
        public var op: Mailchimp.List.Options.Conditions.SocialProfilesInfluenceSegment.Op
        public var value: Double
        public var conditionType: String?

        public init(op: Mailchimp.List.Options.Conditions.SocialProfilesInfluenceSegment.Op, value: Double, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .socialInfluence
        }

        private init(
            field: Mailchimp.List.Options.Conditions.SocialProfilesInfluenceSegment.Field,
            op: Mailchimp.List.Options.Conditions.SocialProfilesInfluenceSegment.Op,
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

extension Mailchimp.List.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SocialProfilesSocialNetworkSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.List.Options.Conditions.SocialProfilesSocialNetworkSegment.Field
        public var op: Mailchimp.List.Options.Conditions.SocialProfilesSocialNetworkSegment.Op
        public var value: Mailchimp.List.Options.Conditions.SocialProfilesSocialNetworkSegment.Value
        public var conditionType: String?

        public init(
            op: Mailchimp.List.Options.Conditions.SocialProfilesSocialNetworkSegment.Op,
            value: Mailchimp.List.Options.Conditions.SocialProfilesSocialNetworkSegment.Value,
            conditionType: String? = nil
        ) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .socialNetwork
        }

        private init(
            field: Mailchimp.List.Options.Conditions.SocialProfilesSocialNetworkSegment.Field,
            op: Mailchimp.List.Options.Conditions.SocialProfilesSocialNetworkSegment.Op,
            value: Mailchimp.List.Options.Conditions.SocialProfilesSocialNetworkSegment.Value,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.List.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SocialProfilesSocialNetworkFollowSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.List.Options.Conditions.SocialProfilesSocialNetworkFollowSegment.Field
        public var op: Mailchimp.List.Options.Conditions.SocialProfilesSocialNetworkFollowSegment.Op
        public let value: Mailchimp.List.Options.Conditions.SocialProfilesSocialNetworkFollowSegment.Value
        public var conditionType: String?

        public init(op: Mailchimp.List.Options.Conditions.SocialProfilesSocialNetworkFollowSegment.Op, conditionType: String? = nil) {
            self.op = op
            self.conditionType = conditionType
            self.field = .socialNetwork
            self.value = .twitterFollow
        }

        private init(
            field: Mailchimp.List.Options.Conditions.SocialProfilesSocialNetworkFollowSegment.Field,
            op: Mailchimp.List.Options.Conditions.SocialProfilesSocialNetworkFollowSegment.Op,
            value: Mailchimp.List.Options.Conditions.SocialProfilesSocialNetworkFollowSegment.Value,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.List.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddressMergeFieldSegment: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var op: Mailchimp.List.Options.Conditions.AddressMergeFieldSegment.Op
        public var conditionType: String?
        public var value: String?

        public init(field: String, op: Mailchimp.List.Options.Conditions.AddressMergeFieldSegment.Op, conditionType: String? = nil, value: String? = nil) {
            self.field = field
            self.op = op
            self.conditionType = conditionType
            self.value = value
        }
    }
}

extension Mailchimp.List.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddressZipMergeFieldSegment: Hashable, Sendable, JSON.Coded {
        public var extra: String
        public var field: String
        public let op: Mailchimp.List.Options.Conditions.AddressZipMergeFieldSegment.Op
        public var value: String
        public var conditionType: String?

        public init(extra: String, field: String, value: String, conditionType: String? = nil) {
            self.extra = extra
            self.field = field
            self.value = value
            self.conditionType = conditionType
            self.op = .geoin
        }

        private init(extra: String, field: String, op: Mailchimp.List.Options.Conditions.AddressZipMergeFieldSegment.Op, value: String, conditionType: String?) {
            self.extra = extra
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.List.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BirthdayMergeFieldSegment: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var op: Mailchimp.List.Options.Conditions.BirthdayMergeFieldSegment.Op
        public var conditionType: String?
        public var value: String?

        public init(field: String, op: Mailchimp.List.Options.Conditions.BirthdayMergeFieldSegment.Op, conditionType: String? = nil, value: String? = nil) {
            self.field = field
            self.op = op
            self.conditionType = conditionType
            self.value = value
        }
    }
}

extension Mailchimp.List.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DateMergeFieldSegment: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var op: Mailchimp.List.Options.Conditions.DateMergeFieldSegment.Op
        public var conditionType: String?
        public var value: String?

        public init(field: String, op: Mailchimp.List.Options.Conditions.DateMergeFieldSegment.Op, conditionType: String? = nil, value: String? = nil) {
            self.field = field
            self.op = op
            self.conditionType = conditionType
            self.value = value
        }
    }
}

extension Mailchimp.List.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DropdownRadioMergeFieldSegment: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var op: Mailchimp.List.Options.Conditions.DropdownRadioMergeFieldSegment.Op
        public var conditionType: String?
        public var value: String?

        public init(field: String, op: Mailchimp.List.Options.Conditions.DropdownRadioMergeFieldSegment.Op, conditionType: String? = nil, value: String? = nil) {
            self.field = field
            self.op = op
            self.conditionType = conditionType
            self.value = value
        }
    }
}

extension Mailchimp.List.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextOrNumberMergeFieldSegment: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var op: Mailchimp.List.Options.Conditions.TextOrNumberMergeFieldSegment.Op
        public var conditionType: String?
        public var value: String?

        public init(field: String, op: Mailchimp.List.Options.Conditions.TextOrNumberMergeFieldSegment.Op, conditionType: String? = nil, value: String? = nil) {
            self.field = field
            self.op = op
            self.conditionType = conditionType
            self.value = value
        }
    }
}

extension Mailchimp.List.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSegment: Hashable, Sendable, JSON.Coded {
        public var field: Mailchimp.List.Options.Conditions.EmailSegment.Field
        public var op: Mailchimp.List.Options.Conditions.EmailSegment.Op
        public var conditionType: String?
        public var value: String?

        public init(field: Mailchimp.List.Options.Conditions.EmailSegment.Field, op: Mailchimp.List.Options.Conditions.EmailSegment.Op, conditionType: String? = nil, value: String? = nil) {
            self.field = field
            self.op = op
            self.conditionType = conditionType
            self.value = value
        }
    }
}

extension Mailchimp.List.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PredictedGenderSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.List.Options.Conditions.PredictedGenderSegment.Field
        public var op: Mailchimp.List.Options.Conditions.PredictedGenderSegment.Op
        public var value: Mailchimp.List.Options.Conditions.PredictedGenderSegment.Value
        public var conditionType: String?

        public init(op: Mailchimp.List.Options.Conditions.PredictedGenderSegment.Op, value: Mailchimp.List.Options.Conditions.PredictedGenderSegment.Value, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .predictedGender
        }

        private init(
            field: Mailchimp.List.Options.Conditions.PredictedGenderSegment.Field,
            op: Mailchimp.List.Options.Conditions.PredictedGenderSegment.Op,
            value: Mailchimp.List.Options.Conditions.PredictedGenderSegment.Value,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.List.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PredictedAgeSegment: Hashable, Sendable, JSON.Coded {
        public let field: Mailchimp.List.Options.Conditions.PredictedAgeSegment.Field
        public let op: Mailchimp.List.Options.Conditions.PredictedAgeSegment.Op
        public var value: Mailchimp.List.Options.Conditions.PredictedAgeSegment.Value
        public var conditionType: String?

        public init(value: Mailchimp.List.Options.Conditions.PredictedAgeSegment.Value, conditionType: String? = nil) {
            self.value = value
            self.conditionType = conditionType
            self.field = .predictedAgeRange
            self.op = .`is`
        }

        private init(
            field: Mailchimp.List.Options.Conditions.PredictedAgeSegment.Field,
            op: Mailchimp.List.Options.Conditions.PredictedAgeSegment.Op,
            value: Mailchimp.List.Options.Conditions.PredictedAgeSegment.Value,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension Mailchimp.List.Options.Conditions {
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

extension Mailchimp.List.Options.Match {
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

extension Mailchimp.List.Options {
    public enum Conditions: Hashable, Sendable, JSON.Coded {
        indirect case aimSegment(Mailchimp.List.Options.Conditions.AimSegment)
        indirect case automationSegment(Mailchimp.List.Options.Conditions.AutomationSegment)
        indirect case pollActivitySegment(Mailchimp.List.Options.Conditions.PollActivitySegment)
        indirect case conversationSegment(Mailchimp.List.Options.Conditions.ConversationSegment)
        indirect case dateSegment(Mailchimp.List.Options.Conditions.DateSegment)
        indirect case emailClientSegment(Mailchimp.List.Options.Conditions.EmailClientSegment)
        indirect case languageSegment(Mailchimp.List.Options.Conditions.LanguageSegment)
        indirect case memberRatingSegment(Mailchimp.List.Options.Conditions.MemberRatingSegment)
        indirect case signupSourceSegment(Mailchimp.List.Options.Conditions.SignupSourceSegment)
        indirect case surveyMonkeySegment(Mailchimp.List.Options.Conditions.SurveyMonkeySegment)
        indirect case vipSegment(Mailchimp.List.Options.Conditions.VipSegment)
        indirect case interestsSegment(Mailchimp.List.Options.Conditions.InterestsSegment)
        indirect case ecommerceCategorySegment(Mailchimp.List.Options.Conditions.EcommerceCategorySegment)
        indirect case ecommerceNumberSegment(Mailchimp.List.Options.Conditions.EcommerceNumberSegment)
        indirect case ecommercePurchasedSegment(Mailchimp.List.Options.Conditions.EcommercePurchasedSegment)
        indirect case ecommerceSpentSegment(Mailchimp.List.Options.Conditions.EcommerceSpentSegment)
        indirect case ecommercePurchasedStoreSegment(Mailchimp.List.Options.Conditions.EcommercePurchasedStoreSegment)
        indirect case goalActivitySegment(Mailchimp.List.Options.Conditions.GoalActivitySegment)
        indirect case goalTimestampSegment(Mailchimp.List.Options.Conditions.GoalTimestampSegment)
        indirect case similarSubscribersSegmentMemberSegment(Mailchimp.List.Options.Conditions.SimilarSubscribersSegmentMemberSegment)
        indirect case staticSegmentMemberSegment(Mailchimp.List.Options.Conditions.StaticSegmentMemberSegment)
        indirect case locationBasedSegment(Mailchimp.List.Options.Conditions.LocationBasedSegment)
        indirect case geolocationSegment(Mailchimp.List.Options.Conditions.GeolocationSegment)
        indirect case usZipCodeSegment(Mailchimp.List.Options.Conditions.UsZipCodeSegment)
        indirect case unknownLocationBasedSegment(Mailchimp.List.Options.Conditions.UnknownLocationBasedSegment)
        indirect case zipCodeLocationBasedSegment(Mailchimp.List.Options.Conditions.ZipCodeLocationBasedSegment)
        indirect case socialProfilesAgeSegment(Mailchimp.List.Options.Conditions.SocialProfilesAgeSegment)
        indirect case socialProfilesGenderSegment(Mailchimp.List.Options.Conditions.SocialProfilesGenderSegment)
        indirect case socialProfilesInfluenceSegment(Mailchimp.List.Options.Conditions.SocialProfilesInfluenceSegment)
        indirect case socialProfilesSocialNetworkSegment(Mailchimp.List.Options.Conditions.SocialProfilesSocialNetworkSegment)
        indirect case socialProfilesSocialNetworkFollowSegment(Mailchimp.List.Options.Conditions.SocialProfilesSocialNetworkFollowSegment)
        indirect case addressMergeFieldSegment(Mailchimp.List.Options.Conditions.AddressMergeFieldSegment)
        indirect case addressZipMergeFieldSegment(Mailchimp.List.Options.Conditions.AddressZipMergeFieldSegment)
        indirect case birthdayMergeFieldSegment(Mailchimp.List.Options.Conditions.BirthdayMergeFieldSegment)
        indirect case dateMergeFieldSegment(Mailchimp.List.Options.Conditions.DateMergeFieldSegment)
        indirect case dropdownRadioMergeFieldSegment(Mailchimp.List.Options.Conditions.DropdownRadioMergeFieldSegment)
        indirect case textOrNumberMergeFieldSegment(Mailchimp.List.Options.Conditions.TextOrNumberMergeFieldSegment)
        indirect case emailSegment(Mailchimp.List.Options.Conditions.EmailSegment)
        indirect case predictedGenderSegment(Mailchimp.List.Options.Conditions.PredictedGenderSegment)
        indirect case predictedAgeSegment(Mailchimp.List.Options.Conditions.PredictedAgeSegment)
        indirect case newSubscribersPrebuiltSegment(Mailchimp.List.Options.Conditions.NewSubscribersPrebuiltSegment)
        case other(JSON)
    }
}

extension Mailchimp.List.Options {
    public enum Match: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case any
        case all
        case other(String)
    }
}

extension Mailchimp.List.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "saved": .saved
            case "static": .`static`
            case "fuzzy": .fuzzy
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .saved: "saved"
        case .`static`: "static"
        case .fuzzy: "fuzzy"
        case .other(let value): value
        }
    }
}

extension Mailchimp.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: Mailchimp.List.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: Mailchimp.List.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension Mailchimp.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Options: Hashable, Sendable, JSON.Coded {
        public var conditions: [Mailchimp.List.Options.Conditions]?
        public var match: Mailchimp.List.Options.Match?

        public init(conditions: [Mailchimp.List.Options.Conditions]? = nil, match: Mailchimp.List.Options.Match? = nil) {
            self.conditions = conditions
            self.match = match
        }
    }
}

extension Mailchimp.List {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case saved
        case `static`
        case fuzzy
        case other(String)
    }
}
