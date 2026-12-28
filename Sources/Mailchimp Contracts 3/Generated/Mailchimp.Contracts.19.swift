import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_2

extension MailchimpContracts3.Lists {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Segments: Segments.Interface, Sendable {
        public protocol Interface {
            var members: MailchimpContracts3.Lists.Segments.Members { get }
            func list(listId: String, _ query: MailchimpContracts3.Lists.Segments.Request.ListQuery) async throws(Mailchimp.Failure) -> MailchimpContracts3.Lists.Segments.Reply.List
            func create(listId: String, _ request: MailchimpContracts3.Lists.Segments.Request.Create) async throws(Mailchimp.Failure) -> Mailchimp.List
            func get(listId: String, segmentId: String, _ query: MailchimpContracts3.Lists.Segments.Request.GetQuery) async throws(Mailchimp.Failure) -> Mailchimp.List
            func batchMembers(
                listId: String,
                segmentId: String,
                _ request: MailchimpContracts3.Lists.Segments.Request.BatchMembers
            ) async throws(Mailchimp.Failure) -> MailchimpContracts3.Lists.Segments.Reply.BatchMembers
            func update(listId: String, segmentId: String, _ request: MailchimpContracts3.Lists.Segments.Request.Update) async throws(Mailchimp.Failure) -> Mailchimp.List
            func delete(listId: String, segmentId: String) async throws(Mailchimp.Failure)
        }
    }
}

extension MailchimpContracts3.Lists.Segments: HTTP.Interface {}

extension MailchimpContracts3.Lists.Segments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/lists"
        \.listId
        "segments"
        HTTP.Query.form(MailchimpContracts3.Lists.Segments.Request.ListQuery.self)
    }
}

extension MailchimpContracts3.Lists.Segments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "3.0/lists"
        \.listId
        "segments"
        HTTP.Body.json(MailchimpContracts3.Lists.Segments.Request.Create.self)
    }
}

extension MailchimpContracts3.Lists.Segments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/lists"
        \.listId
        "segments"
        \.segmentId
        HTTP.Query.form(MailchimpContracts3.Lists.Segments.Request.GetQuery.self)
    }
}

extension MailchimpContracts3.Lists.Segments.BatchMembers: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "3.0/lists"
        \.listId
        "segments"
        \.segmentId
        HTTP.Body.json(MailchimpContracts3.Lists.Segments.Request.BatchMembers.self)
    }
}

extension MailchimpContracts3.Lists.Segments.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "3.0/lists"
        \.listId
        "segments"
        \.segmentId
        HTTP.Body.json(MailchimpContracts3.Lists.Segments.Request.Update.self)
    }
}

extension MailchimpContracts3.Lists.Segments.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "3.0/lists"
        \.listId
        "segments"
        \.segmentId
    }
}

extension MailchimpContracts3.Lists.Segments {
    public enum Request {}
}

extension MailchimpContracts3.Lists.Segments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: Mailchimp.Joined<String>?
        public var excludeFields: Mailchimp.Joined<String>?
        public var count: Int64?
        public var offset: Int64?
        public var type: String?
        public var sinceCreatedAt: String?
        public var beforeCreatedAt: String?
        public var includeCleaned: Bool?
        public var includeTransactional: Bool?
        public var includeUnsubscribed: Bool?
        public var sinceUpdatedAt: String?
        public var beforeUpdatedAt: String?
        public var excludeType: MailchimpContracts3.Lists.Segments.Request.ListQuery.ExcludeType?

        public init(
            fields: Mailchimp.Joined<String>? = nil,
            excludeFields: Mailchimp.Joined<String>? = nil,
            count: Int64? = nil,
            offset: Int64? = nil,
            type: String? = nil,
            sinceCreatedAt: String? = nil,
            beforeCreatedAt: String? = nil,
            includeCleaned: Bool? = nil,
            includeTransactional: Bool? = nil,
            includeUnsubscribed: Bool? = nil,
            sinceUpdatedAt: String? = nil,
            beforeUpdatedAt: String? = nil,
            excludeType: MailchimpContracts3.Lists.Segments.Request.ListQuery.ExcludeType? = nil
        ) {
            self.fields = fields
            self.excludeFields = excludeFields
            self.count = count
            self.offset = offset
            self.type = type
            self.sinceCreatedAt = sinceCreatedAt
            self.beforeCreatedAt = beforeCreatedAt
            self.includeCleaned = includeCleaned
            self.includeTransactional = includeTransactional
            self.includeUnsubscribed = includeUnsubscribed
            self.sinceUpdatedAt = sinceUpdatedAt
            self.beforeUpdatedAt = beforeUpdatedAt
            self.excludeType = excludeType
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var options: MailchimpContracts3.Lists.Segments.Request.Create.Options?
        public var staticSegment: [String]?

        public init(name: String, options: MailchimpContracts3.Lists.Segments.Request.Create.Options? = nil, staticSegment: [String]? = nil) {
            self.name = name
            self.options = options
            self.staticSegment = staticSegment
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: Mailchimp.Joined<String>?
        public var excludeFields: Mailchimp.Joined<String>?
        public var includeCleaned: Bool?
        public var includeTransactional: Bool?
        public var includeUnsubscribed: Bool?

        public init(
            fields: Mailchimp.Joined<String>? = nil,
            excludeFields: Mailchimp.Joined<String>? = nil,
            includeCleaned: Bool? = nil,
            includeTransactional: Bool? = nil,
            includeUnsubscribed: Bool? = nil
        ) {
            self.fields = fields
            self.excludeFields = excludeFields
            self.includeCleaned = includeCleaned
            self.includeTransactional = includeTransactional
            self.includeUnsubscribed = includeUnsubscribed
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchMembers: Hashable, Sendable, JSON.Coded {
        public var membersToAdd: [String]?
        public var membersToRemove: [String]?

        public init(membersToAdd: [String]? = nil, membersToRemove: [String]? = nil) {
            self.membersToAdd = membersToAdd
            self.membersToRemove = membersToRemove
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var options: MailchimpContracts3.Lists.Segments.Request.Update.Options?
        public var staticSegment: [String]?

        public init(name: String? = nil, options: MailchimpContracts3.Lists.Segments.Request.Update.Options? = nil, staticSegment: [String]? = nil) {
            self.name = name
            self.options = options
            self.staticSegment = staticSegment
        }
    }
}

extension MailchimpContracts3.Lists.Segments {
    public enum Reply {}
}

extension MailchimpContracts3.Lists.Segments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts3.Lists.Segments.Reply.List.Links]?
        public var listId: String?
        public var segments: [Mailchimp.List]?
        public var totalItems: Int64?

        public init(links: [MailchimpContracts3.Lists.Segments.Reply.List.Links]? = nil, listId: String? = nil, segments: [Mailchimp.List]? = nil, totalItems: Int64? = nil) {
            self.links = links
            self.listId = listId
            self.segments = segments
            self.totalItems = totalItems
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchMembers: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts3.Lists.Segments.Reply.BatchMembers.Links]?
        public var errorCount: Int64?
        public var errors: [MailchimpContracts3.Lists.Segments.Reply.BatchMembers.Errors]?
        public var membersAdded: [Mailchimp.ListsPost]?
        public var membersRemoved: [Mailchimp.ListsPost]?
        public var totalAdded: Int64?
        public var totalRemoved: Int64?

        public init(
            links: [MailchimpContracts3.Lists.Segments.Reply.BatchMembers.Links]? = nil,
            errorCount: Int64? = nil,
            errors: [MailchimpContracts3.Lists.Segments.Reply.BatchMembers.Errors]? = nil,
            membersAdded: [Mailchimp.ListsPost]? = nil,
            membersRemoved: [Mailchimp.ListsPost]? = nil,
            totalAdded: Int64? = nil,
            totalRemoved: Int64? = nil
        ) {
            self.links = links
            self.errorCount = errorCount
            self.errors = errors
            self.membersAdded = membersAdded
            self.membersRemoved = membersRemoved
            self.totalAdded = totalAdded
            self.totalRemoved = totalRemoved
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Request.ListQuery.ExcludeType {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.ListQuery {
    public enum ExcludeType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case saved
        case `static`
        case fuzzy
    }
}

extension MailchimpContracts3.Lists.Segments.Reply.List.Links.Method {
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

extension MailchimpContracts3.Lists.Segments.Reply.List.Links {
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

extension MailchimpContracts3.Lists.Segments.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts3.Lists.Segments.Reply.List.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts3.Lists.Segments.Reply.List.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.AimSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.AimSegment {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.AutomationSegment.Field {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.AutomationSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.AutomationSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case automation
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.AutomationSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case started
        case completed
        case notStarted
        case notCompleted
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.PollActivitySegment.Field {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.PollActivitySegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.PollActivitySegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case poll
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.PollActivitySegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case member
        case notmember
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.ConversationSegment.Field {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.ConversationSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.ConversationSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case conversation
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.ConversationSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case member
        case notmember
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.DateSegment.Field {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.DateSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.DateSegment {
    public enum Field: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case timestampOpt
        case infoChanged
        case ecommDate
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.DateSegment {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EmailClientSegment.Field {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EmailClientSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EmailClientSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case emailClient = "email_client"
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EmailClientSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case clientIs
        case clientNot
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.LanguageSegment.Field {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.LanguageSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.LanguageSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case language
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.LanguageSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case not
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.MemberRatingSegment.Field {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.MemberRatingSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.MemberRatingSegment.Value {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.MemberRatingSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rating
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.MemberRatingSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case not
        case greater
        case less
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.MemberRatingSegment {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SignupSourceSegment.ConditionType {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SignupSourceSegment.Field {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SignupSourceSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SignupSourceSegment {
    public enum ConditionType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signupSource = "SignupSource"
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SignupSourceSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case source
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SignupSourceSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sourceIs
        case sourceNot
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SurveyMonkeySegment.Field {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SurveyMonkeySegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SurveyMonkeySegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case surveyMonkey = "survey_monkey"
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SurveyMonkeySegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case started
        case completed
        case notStarted
        case notCompleted
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.VipSegment.Field {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.VipSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.VipSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gmonkey
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.VipSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case member
        case notmember
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.InterestsSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.InterestsSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case interestcontains
        case interestcontainsall
        case interestnotcontains
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EcommerceCategorySegment.Field {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EcommerceCategorySegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EcommerceCategorySegment {
    public enum Field: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ecommCat
        case ecommProd
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EcommerceCategorySegment {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EcommerceNumberSegment.Field {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EcommerceNumberSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EcommerceNumberSegment.Value {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EcommerceNumberSegment {
    public enum Field: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ecommSpentAvg
        case ecommOrders
        case ecommProdAll
        case ecommAvgOrd
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EcommerceNumberSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case not
        case greater
        case less
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EcommerceNumberSegment {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EcommercePurchasedSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EcommercePurchasedSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case member
        case notmember
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EcommerceSpentSegment.Field {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EcommerceSpentSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EcommerceSpentSegment.Value {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EcommerceSpentSegment {
    public enum Field: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ecommSpentOne
        case ecommSpentAll
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EcommerceSpentSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case greater
        case less
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EcommerceSpentSegment {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EcommercePurchasedStoreSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EcommercePurchasedStoreSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case not
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.GoalActivitySegment.Field {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.GoalActivitySegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.GoalActivitySegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case goal
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.GoalActivitySegment {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.GoalTimestampSegment.Field {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.GoalTimestampSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.GoalTimestampSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case goalLastVisited = "goal_last_visited"
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.GoalTimestampSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case greater
        case less
        case `is`
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SimilarSubscribersSegmentMemberSegment.Field {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SimilarSubscribersSegmentMemberSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SimilarSubscribersSegmentMemberSegment.Value {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SimilarSubscribersSegmentMemberSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fuzzySegment = "fuzzy_segment"
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SimilarSubscribersSegmentMemberSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fuzzyIs
        case fuzzyNot
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SimilarSubscribersSegmentMemberSegment {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.StaticSegmentMemberSegment.Field {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.StaticSegmentMemberSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.StaticSegmentMemberSegment.Value {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.StaticSegmentMemberSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case staticSegment = "static_segment"
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.StaticSegmentMemberSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case staticIs
        case staticNot
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.StaticSegmentMemberSegment {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.LocationBasedSegment.Field {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.LocationBasedSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.LocationBasedSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ipgeo
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.LocationBasedSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ipgeocountry
        case ipgeonotcountry
        case ipgeostate
        case ipgeonotstate
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.GeolocationSegment.Field {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.GeolocationSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.GeolocationSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ipgeo
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.GeolocationSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ipgeoin
        case ipgeonotin
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.UsZipCodeSegment.Field {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.UsZipCodeSegment.Op {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.UsZipCodeSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ipgeo
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.UsZipCodeSegment {
    public enum Op: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ipgeoinzip
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.UnknownLocationBasedSegment.Field {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.UnknownLocationBasedSegment.Op {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.UnknownLocationBasedSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ipgeo
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.UnknownLocationBasedSegment {
    public enum Op: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ipgeounknown
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.ZipCodeLocationBasedSegment.Field {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.ZipCodeLocationBasedSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.ZipCodeLocationBasedSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ipgeo
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.ZipCodeLocationBasedSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ipgeoiszip
        case ipgeonotzip
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesAgeSegment.Field {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesAgeSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesAgeSegment.Value {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesAgeSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case socialAge = "social_age"
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesAgeSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case not
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesAgeSegment {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _1824
        case _2534
        case _3554
        case _55
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesGenderSegment.Field {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesGenderSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesGenderSegment.Value {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesGenderSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case socialGender = "social_gender"
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesGenderSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case not
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesGenderSegment {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case male
        case female
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesInfluenceSegment.Field {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesInfluenceSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesInfluenceSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case socialInfluence = "social_influence"
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesInfluenceSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case not
        case greater
        case less
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesSocialNetworkSegment.Field {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesSocialNetworkSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesSocialNetworkSegment.Value {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesSocialNetworkSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case socialNetwork = "social_network"
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesSocialNetworkSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case member
        case notmember
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesSocialNetworkSegment {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesSocialNetworkFollowSegment.Field {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesSocialNetworkFollowSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesSocialNetworkFollowSegment.Value {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesSocialNetworkFollowSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case socialNetwork = "social_network"
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesSocialNetworkFollowSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case follow
        case notfollow
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesSocialNetworkFollowSegment {
    public enum Value: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case twitterFollow = "twitter_follow"
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.AddressMergeFieldSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.AddressMergeFieldSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contains
        case notcontain
        case blank
        case blankNot
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.AddressZipMergeFieldSegment.Op {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.AddressZipMergeFieldSegment {
    public enum Op: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case geoin
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.BirthdayMergeFieldSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.BirthdayMergeFieldSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case not
        case blank
        case blankNot
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.DateMergeFieldSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.DateMergeFieldSegment {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.DropdownRadioMergeFieldSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.DropdownRadioMergeFieldSegment {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.TextOrNumberMergeFieldSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.TextOrNumberMergeFieldSegment {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EmailSegment.Field {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EmailSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EmailSegment {
    public enum Field: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case merge0
        case email
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EmailSegment {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.PredictedGenderSegment.Field {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.PredictedGenderSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.PredictedGenderSegment.Value {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.PredictedGenderSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case predictedGender = "predicted_gender"
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.PredictedGenderSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case not
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.PredictedGenderSegment {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case male
        case female
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.PredictedAgeSegment.Field {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.PredictedAgeSegment.Op {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.PredictedAgeSegment.Value {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.PredictedAgeSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case predictedAgeRange = "predicted_age_range"
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.PredictedAgeSegment {
    public enum Op: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `is`
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.PredictedAgeSegment {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions {
    public static var coder: Mailchimp.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["field"] == .string("ipgeo") && json["op"] == .string("ipgeoinzip") {
                    return .usZipCodeSegment(try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.UsZipCodeSegment.coder.parse(json: json))
                }
                if json.isObject && json["condition_type"] == .string("SignupSource") && json["field"] == .string("source") {
                    return .signupSourceSegment(try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SignupSourceSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("social_network") && json["value"] == .string("twitter_follow") {
                    return .socialProfilesSocialNetworkFollowSegment(
                        try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesSocialNetworkFollowSegment.coder.parse(json: json)
                    )
                }
                if json.isObject && json["field"] == .string("predicted_age_range") && json["op"] == .string("is") {
                    return .predictedAgeSegment(try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.PredictedAgeSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("ipgeo") && json["op"] == .string("ipgeounknown") {
                    return .unknownLocationBasedSegment(try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.UnknownLocationBasedSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("ipgeo") {
                    do throws(JSON.Error) {
                        return .geolocationSegment(try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.GeolocationSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["op"] == .string("geoin") {
                    return .addressZipMergeFieldSegment(try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.AddressZipMergeFieldSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("automation") {
                    return .automationSegment(try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.AutomationSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("poll") {
                    return .pollActivitySegment(try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.PollActivitySegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("conversation") {
                    return .conversationSegment(try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.ConversationSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("email_client") {
                    return .emailClientSegment(try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EmailClientSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("language") {
                    return .languageSegment(try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.LanguageSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("rating") {
                    return .memberRatingSegment(try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.MemberRatingSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("survey_monkey") {
                    return .surveyMonkeySegment(try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SurveyMonkeySegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("goal") {
                    return .goalActivitySegment(try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.GoalActivitySegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("goal_last_visited") {
                    return .goalTimestampSegment(try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.GoalTimestampSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("fuzzy_segment") {
                    return .similarSubscribersSegmentMemberSegment(
                        try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SimilarSubscribersSegmentMemberSegment.coder.parse(json: json)
                    )
                }
                if json.isObject && json["field"] == .string("static_segment") {
                    return .staticSegmentMemberSegment(try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.StaticSegmentMemberSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("ipgeo") {
                    do throws(JSON.Error) {
                        return .locationBasedSegment(try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.LocationBasedSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["field"] == .string("ipgeo") {
                    return .zipCodeLocationBasedSegment(try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.ZipCodeLocationBasedSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("social_age") {
                    return .socialProfilesAgeSegment(try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesAgeSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("social_gender") {
                    return .socialProfilesGenderSegment(try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesGenderSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("social_influence") {
                    return .socialProfilesInfluenceSegment(try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesInfluenceSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("social_network") {
                    return .socialProfilesSocialNetworkSegment(try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesSocialNetworkSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("predicted_gender") {
                    return .predictedGenderSegment(try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.PredictedGenderSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("gmonkey") {
                    return .vipSegment(try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.VipSegment.coder.parse(json: json))
                }
                if json.isObject && Mailchimp.has(json, ["field", "op", "value"]) {
                    do throws(JSON.Error) {
                        return .dateSegment(try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.DateSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Mailchimp.has(json, ["field", "op", "value"]) {
                    return .ecommerceNumberSegment(try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EcommerceNumberSegment.coder.parse(json: json))
                }
                if json.isObject && Mailchimp.has(json, ["field", "op"]) {
                    do throws(JSON.Error) {
                        return .addressMergeFieldSegment(try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.AddressMergeFieldSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Mailchimp.has(json, ["field", "op"]) {
                    do throws(JSON.Error) {
                        return .birthdayMergeFieldSegment(try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.BirthdayMergeFieldSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Mailchimp.has(json, ["field", "op"]) {
                    do throws(JSON.Error) {
                        return .dateMergeFieldSegment(try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.DateMergeFieldSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Mailchimp.has(json, ["field", "op"]) {
                    do throws(JSON.Error) {
                        return .dropdownRadioMergeFieldSegment(try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.DropdownRadioMergeFieldSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Mailchimp.has(json, ["field", "op"]) {
                    do throws(JSON.Error) {
                        return .textOrNumberMergeFieldSegment(try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.TextOrNumberMergeFieldSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Mailchimp.has(json, ["field", "op"]) {
                    return .emailSegment(try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EmailSegment.coder.parse(json: json))
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .aimSegment(try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.AimSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .interestsSegment(try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.InterestsSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .ecommerceCategorySegment(try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EcommerceCategorySegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .ecommercePurchasedSegment(try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EcommercePurchasedSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .ecommerceSpentSegment(try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EcommerceSpentSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .ecommercePurchasedStoreSegment(try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EcommercePurchasedStoreSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    return .newSubscribersPrebuiltSegment(try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.NewSubscribersPrebuiltSegment.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .aimSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.AimSegment.coder.json(value)
                case .automationSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.AutomationSegment.coder.json(value)
                case .pollActivitySegment(let value): try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.PollActivitySegment.coder.json(value)
                case .conversationSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.ConversationSegment.coder.json(value)
                case .dateSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.DateSegment.coder.json(value)
                case .emailClientSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EmailClientSegment.coder.json(value)
                case .languageSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.LanguageSegment.coder.json(value)
                case .memberRatingSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.MemberRatingSegment.coder.json(value)
                case .signupSourceSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SignupSourceSegment.coder.json(value)
                case .surveyMonkeySegment(let value): try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SurveyMonkeySegment.coder.json(value)
                case .vipSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.VipSegment.coder.json(value)
                case .interestsSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.InterestsSegment.coder.json(value)
                case .ecommerceCategorySegment(let value): try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EcommerceCategorySegment.coder.json(value)
                case .ecommerceNumberSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EcommerceNumberSegment.coder.json(value)
                case .ecommercePurchasedSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EcommercePurchasedSegment.coder.json(value)
                case .ecommerceSpentSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EcommerceSpentSegment.coder.json(value)
                case .ecommercePurchasedStoreSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EcommercePurchasedStoreSegment.coder.json(value)
                case .goalActivitySegment(let value): try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.GoalActivitySegment.coder.json(value)
                case .goalTimestampSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.GoalTimestampSegment.coder.json(value)

                case .similarSubscribersSegmentMemberSegment(let value):
                    try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SimilarSubscribersSegmentMemberSegment.coder.json(value)

                case .staticSegmentMemberSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.StaticSegmentMemberSegment.coder.json(value)
                case .locationBasedSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.LocationBasedSegment.coder.json(value)
                case .geolocationSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.GeolocationSegment.coder.json(value)
                case .usZipCodeSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.UsZipCodeSegment.coder.json(value)
                case .unknownLocationBasedSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.UnknownLocationBasedSegment.coder.json(value)
                case .zipCodeLocationBasedSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.ZipCodeLocationBasedSegment.coder.json(value)
                case .socialProfilesAgeSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesAgeSegment.coder.json(value)
                case .socialProfilesGenderSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesGenderSegment.coder.json(value)
                case .socialProfilesInfluenceSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesInfluenceSegment.coder.json(value)
                case .socialProfilesSocialNetworkSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesSocialNetworkSegment.coder.json(value)

                case .socialProfilesSocialNetworkFollowSegment(let value):
                    try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesSocialNetworkFollowSegment.coder.json(value)

                case .addressMergeFieldSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.AddressMergeFieldSegment.coder.json(value)
                case .addressZipMergeFieldSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.AddressZipMergeFieldSegment.coder.json(value)
                case .birthdayMergeFieldSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.BirthdayMergeFieldSegment.coder.json(value)
                case .dateMergeFieldSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.DateMergeFieldSegment.coder.json(value)
                case .dropdownRadioMergeFieldSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.DropdownRadioMergeFieldSegment.coder.json(value)
                case .textOrNumberMergeFieldSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.TextOrNumberMergeFieldSegment.coder.json(value)
                case .emailSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EmailSegment.coder.json(value)
                case .predictedGenderSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.PredictedGenderSegment.coder.json(value)
                case .predictedAgeSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.PredictedAgeSegment.coder.json(value)
                case .newSubscribersPrebuiltSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.NewSubscribersPrebuiltSegment.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AimSegment: Hashable, Sendable, JSON.Coded {
        public var conditionType: String?
        public var field: String?
        public var op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.AimSegment.Op?
        public var value: String?

        public init(conditionType: String? = nil, field: String? = nil, op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.AimSegment.Op? = nil, value: String? = nil) {
            self.conditionType = conditionType
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationSegment: Hashable, Sendable, JSON.Coded {
        public let field: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.AutomationSegment.Field
        public var op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.AutomationSegment.Op
        public var value: String
        public var conditionType: String?

        public init(op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.AutomationSegment.Op, value: String, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .automation
        }

        private init(
            field: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.AutomationSegment.Field,
            op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.AutomationSegment.Op,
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PollActivitySegment: Hashable, Sendable, JSON.Coded {
        public let field: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.PollActivitySegment.Field
        public var op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.PollActivitySegment.Op
        public var value: Double
        public var conditionType: String?

        public init(op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.PollActivitySegment.Op, value: Double, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .poll
        }

        private init(
            field: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.PollActivitySegment.Field,
            op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.PollActivitySegment.Op,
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationSegment: Hashable, Sendable, JSON.Coded {
        public let field: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.ConversationSegment.Field
        public var op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.ConversationSegment.Op
        public var value: String
        public var conditionType: String?

        public init(op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.ConversationSegment.Op, value: String, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .conversation
        }

        private init(
            field: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.ConversationSegment.Field,
            op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.ConversationSegment.Op,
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DateSegment: Hashable, Sendable, JSON.Coded {
        public var field: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.DateSegment.Field
        public var op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.DateSegment.Op
        public var value: String
        public var conditionType: String?
        public var extra: String?

        public init(
            field: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.DateSegment.Field,
            op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.DateSegment.Op,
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailClientSegment: Hashable, Sendable, JSON.Coded {
        public let field: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EmailClientSegment.Field
        public var op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EmailClientSegment.Op
        public var value: String
        public var conditionType: String?

        public init(op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EmailClientSegment.Op, value: String, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .emailClient
        }

        private init(
            field: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EmailClientSegment.Field,
            op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EmailClientSegment.Op,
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LanguageSegment: Hashable, Sendable, JSON.Coded {
        public let field: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.LanguageSegment.Field
        public var op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.LanguageSegment.Op
        public var value: String
        public var conditionType: String?

        public init(op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.LanguageSegment.Op, value: String, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .language
        }

        private init(
            field: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.LanguageSegment.Field,
            op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.LanguageSegment.Op,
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MemberRatingSegment: Hashable, Sendable, JSON.Coded {
        public let field: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.MemberRatingSegment.Field
        public var op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.MemberRatingSegment.Op
        public var value: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.MemberRatingSegment.Value
        public var conditionType: String?

        public init(
            op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.MemberRatingSegment.Op,
            value: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.MemberRatingSegment.Value,
            conditionType: String? = nil
        ) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .rating
        }

        private init(
            field: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.MemberRatingSegment.Field,
            op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.MemberRatingSegment.Op,
            value: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.MemberRatingSegment.Value,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignupSourceSegment: Hashable, Sendable, JSON.Coded {
        public let conditionType: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SignupSourceSegment.ConditionType
        public let field: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SignupSourceSegment.Field
        public var op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SignupSourceSegment.Op
        public var value: String?

        public init(op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SignupSourceSegment.Op, value: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = .signupSource
            self.field = .source
        }

        private init(
            conditionType: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SignupSourceSegment.ConditionType,
            field: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SignupSourceSegment.Field,
            op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SignupSourceSegment.Op,
            value: String?
        ) {
            self.conditionType = conditionType
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SurveyMonkeySegment: Hashable, Sendable, JSON.Coded {
        public let field: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SurveyMonkeySegment.Field
        public var op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SurveyMonkeySegment.Op
        public var value: String
        public var conditionType: String?

        public init(op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SurveyMonkeySegment.Op, value: String, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .surveyMonkey
        }

        private init(
            field: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SurveyMonkeySegment.Field,
            op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SurveyMonkeySegment.Op,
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VipSegment: Hashable, Sendable, JSON.Coded {
        public let field: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.VipSegment.Field
        public var op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.VipSegment.Op
        public var conditionType: String?

        public init(op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.VipSegment.Op, conditionType: String? = nil) {
            self.op = op
            self.conditionType = conditionType
            self.field = .gmonkey
        }

        private init(
            field: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.VipSegment.Field,
            op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.VipSegment.Op,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.conditionType = conditionType
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InterestsSegment: Hashable, Sendable, JSON.Coded {
        public var conditionType: String?
        public var field: String?
        public var op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.InterestsSegment.Op?
        public var value: [String]?

        public init(conditionType: String? = nil, field: String? = nil, op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.InterestsSegment.Op? = nil, value: [String]? = nil) {
            self.conditionType = conditionType
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EcommerceCategorySegment: Hashable, Sendable, JSON.Coded {
        public var conditionType: String?
        public var field: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EcommerceCategorySegment.Field?
        public var op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EcommerceCategorySegment.Op?
        public var value: String?

        public init(
            conditionType: String? = nil,
            field: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EcommerceCategorySegment.Field? = nil,
            op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EcommerceCategorySegment.Op? = nil,
            value: String? = nil
        ) {
            self.conditionType = conditionType
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EcommerceNumberSegment: Hashable, Sendable, JSON.Coded {
        public var field: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EcommerceNumberSegment.Field
        public var op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EcommerceNumberSegment.Op
        public var value: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EcommerceNumberSegment.Value
        public var conditionType: String?

        public init(
            field: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EcommerceNumberSegment.Field,
            op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EcommerceNumberSegment.Op,
            value: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EcommerceNumberSegment.Value,
            conditionType: String? = nil
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EcommercePurchasedSegment: Hashable, Sendable, JSON.Coded {
        public var conditionType: String?
        public var field: String?
        public var op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EcommercePurchasedSegment.Op?

        public init(conditionType: String? = nil, field: String? = nil, op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EcommercePurchasedSegment.Op? = nil) {
            self.conditionType = conditionType
            self.field = field
            self.op = op
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EcommerceSpentSegment: Hashable, Sendable, JSON.Coded {
        public var conditionType: String?
        public var field: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EcommerceSpentSegment.Field?
        public var op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EcommerceSpentSegment.Op?
        public var value: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EcommerceSpentSegment.Value?

        public init(
            conditionType: String? = nil,
            field: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EcommerceSpentSegment.Field? = nil,
            op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EcommerceSpentSegment.Op? = nil,
            value: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EcommerceSpentSegment.Value? = nil
        ) {
            self.conditionType = conditionType
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EcommercePurchasedStoreSegment: Hashable, Sendable, JSON.Coded {
        public var conditionType: String?
        public var field: String?
        public var op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EcommercePurchasedStoreSegment.Op?
        public var value: String?

        public init(
            conditionType: String? = nil,
            field: String? = nil,
            op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EcommercePurchasedStoreSegment.Op? = nil,
            value: String? = nil
        ) {
            self.conditionType = conditionType
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoalActivitySegment: Hashable, Sendable, JSON.Coded {
        public let field: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.GoalActivitySegment.Field
        public var op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.GoalActivitySegment.Op
        public var value: String
        public var conditionType: String?

        public init(op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.GoalActivitySegment.Op, value: String, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .goal
        }

        private init(
            field: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.GoalActivitySegment.Field,
            op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.GoalActivitySegment.Op,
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoalTimestampSegment: Hashable, Sendable, JSON.Coded {
        public let field: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.GoalTimestampSegment.Field
        public var op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.GoalTimestampSegment.Op
        public var value: String
        public var conditionType: String?

        public init(op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.GoalTimestampSegment.Op, value: String, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .goalLastVisited
        }

        private init(
            field: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.GoalTimestampSegment.Field,
            op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.GoalTimestampSegment.Op,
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SimilarSubscribersSegmentMemberSegment: Hashable, Sendable, JSON.Coded {
        public let field: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SimilarSubscribersSegmentMemberSegment.Field
        public var op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SimilarSubscribersSegmentMemberSegment.Op
        public var value: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SimilarSubscribersSegmentMemberSegment.Value
        public var conditionType: String?

        public init(
            op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SimilarSubscribersSegmentMemberSegment.Op,
            value: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SimilarSubscribersSegmentMemberSegment.Value,
            conditionType: String? = nil
        ) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .fuzzySegment
        }

        private init(
            field: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SimilarSubscribersSegmentMemberSegment.Field,
            op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SimilarSubscribersSegmentMemberSegment.Op,
            value: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SimilarSubscribersSegmentMemberSegment.Value,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StaticSegmentMemberSegment: Hashable, Sendable, JSON.Coded {
        public let field: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.StaticSegmentMemberSegment.Field
        public var op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.StaticSegmentMemberSegment.Op
        public var value: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.StaticSegmentMemberSegment.Value
        public var conditionType: String?

        public init(
            op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.StaticSegmentMemberSegment.Op,
            value: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.StaticSegmentMemberSegment.Value,
            conditionType: String? = nil
        ) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .staticSegment
        }

        private init(
            field: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.StaticSegmentMemberSegment.Field,
            op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.StaticSegmentMemberSegment.Op,
            value: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.StaticSegmentMemberSegment.Value,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LocationBasedSegment: Hashable, Sendable, JSON.Coded {
        public let field: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.LocationBasedSegment.Field
        public var op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.LocationBasedSegment.Op
        public var value: String
        public var conditionType: String?

        public init(op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.LocationBasedSegment.Op, value: String, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .ipgeo
        }

        private init(
            field: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.LocationBasedSegment.Field,
            op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.LocationBasedSegment.Op,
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GeolocationSegment: Hashable, Sendable, JSON.Coded {
        public var addr: String
        public let field: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.GeolocationSegment.Field
        public var lat: String
        public var lng: String
        public var op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.GeolocationSegment.Op
        public var value: Int64
        public var conditionType: String?

        public init(
            addr: String,
            lat: String,
            lng: String,
            op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.GeolocationSegment.Op,
            value: Int64,
            conditionType: String? = nil
        ) {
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
            field: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.GeolocationSegment.Field,
            lat: String,
            lng: String,
            op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.GeolocationSegment.Op,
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsZipCodeSegment: Hashable, Sendable, JSON.Coded {
        public var extra: Int64
        public let field: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.UsZipCodeSegment.Field
        public let op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.UsZipCodeSegment.Op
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
            field: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.UsZipCodeSegment.Field,
            op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.UsZipCodeSegment.Op,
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnknownLocationBasedSegment: Hashable, Sendable, JSON.Coded {
        public let field: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.UnknownLocationBasedSegment.Field
        public let op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.UnknownLocationBasedSegment.Op
        public var conditionType: String?

        public init(conditionType: String? = nil) {
            self.conditionType = conditionType
            self.field = .ipgeo
            self.op = .ipgeounknown
        }

        private init(
            field: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.UnknownLocationBasedSegment.Field,
            op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.UnknownLocationBasedSegment.Op,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.conditionType = conditionType
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZipCodeLocationBasedSegment: Hashable, Sendable, JSON.Coded {
        public let field: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.ZipCodeLocationBasedSegment.Field
        public var op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.ZipCodeLocationBasedSegment.Op
        public var value: Int64
        public var conditionType: String?

        public init(op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.ZipCodeLocationBasedSegment.Op, value: Int64, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .ipgeo
        }

        private init(
            field: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.ZipCodeLocationBasedSegment.Field,
            op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.ZipCodeLocationBasedSegment.Op,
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SocialProfilesAgeSegment: Hashable, Sendable, JSON.Coded {
        public let field: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesAgeSegment.Field
        public var op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesAgeSegment.Op
        public var value: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesAgeSegment.Value
        public var conditionType: String?

        public init(
            op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesAgeSegment.Op,
            value: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesAgeSegment.Value,
            conditionType: String? = nil
        ) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .socialAge
        }

        private init(
            field: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesAgeSegment.Field,
            op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesAgeSegment.Op,
            value: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesAgeSegment.Value,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SocialProfilesGenderSegment: Hashable, Sendable, JSON.Coded {
        public let field: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesGenderSegment.Field
        public var op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesGenderSegment.Op
        public var value: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesGenderSegment.Value
        public var conditionType: String?

        public init(
            op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesGenderSegment.Op,
            value: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesGenderSegment.Value,
            conditionType: String? = nil
        ) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .socialGender
        }

        private init(
            field: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesGenderSegment.Field,
            op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesGenderSegment.Op,
            value: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesGenderSegment.Value,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SocialProfilesInfluenceSegment: Hashable, Sendable, JSON.Coded {
        public let field: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesInfluenceSegment.Field
        public var op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesInfluenceSegment.Op
        public var value: Double
        public var conditionType: String?

        public init(op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesInfluenceSegment.Op, value: Double, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .socialInfluence
        }

        private init(
            field: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesInfluenceSegment.Field,
            op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesInfluenceSegment.Op,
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SocialProfilesSocialNetworkSegment: Hashable, Sendable, JSON.Coded {
        public let field: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesSocialNetworkSegment.Field
        public var op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesSocialNetworkSegment.Op
        public var value: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesSocialNetworkSegment.Value
        public var conditionType: String?

        public init(
            op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesSocialNetworkSegment.Op,
            value: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesSocialNetworkSegment.Value,
            conditionType: String? = nil
        ) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .socialNetwork
        }

        private init(
            field: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesSocialNetworkSegment.Field,
            op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesSocialNetworkSegment.Op,
            value: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesSocialNetworkSegment.Value,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SocialProfilesSocialNetworkFollowSegment: Hashable, Sendable, JSON.Coded {
        public let field: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesSocialNetworkFollowSegment.Field
        public var op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesSocialNetworkFollowSegment.Op
        public let value: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesSocialNetworkFollowSegment.Value
        public var conditionType: String?

        public init(op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesSocialNetworkFollowSegment.Op, conditionType: String? = nil) {
            self.op = op
            self.conditionType = conditionType
            self.field = .socialNetwork
            self.value = .twitterFollow
        }

        private init(
            field: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesSocialNetworkFollowSegment.Field,
            op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesSocialNetworkFollowSegment.Op,
            value: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesSocialNetworkFollowSegment.Value,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddressMergeFieldSegment: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.AddressMergeFieldSegment.Op
        public var conditionType: String?
        public var value: String?

        public init(field: String, op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.AddressMergeFieldSegment.Op, conditionType: String? = nil, value: String? = nil) {
            self.field = field
            self.op = op
            self.conditionType = conditionType
            self.value = value
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddressZipMergeFieldSegment: Hashable, Sendable, JSON.Coded {
        public var extra: String
        public var field: String
        public let op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.AddressZipMergeFieldSegment.Op
        public var value: String
        public var conditionType: String?

        public init(extra: String, field: String, value: String, conditionType: String? = nil) {
            self.extra = extra
            self.field = field
            self.value = value
            self.conditionType = conditionType
            self.op = .geoin
        }

        private init(extra: String, field: String, op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.AddressZipMergeFieldSegment.Op, value: String, conditionType: String?) {
            self.extra = extra
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BirthdayMergeFieldSegment: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.BirthdayMergeFieldSegment.Op
        public var conditionType: String?
        public var value: String?

        public init(field: String, op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.BirthdayMergeFieldSegment.Op, conditionType: String? = nil, value: String? = nil) {
            self.field = field
            self.op = op
            self.conditionType = conditionType
            self.value = value
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DateMergeFieldSegment: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.DateMergeFieldSegment.Op
        public var conditionType: String?
        public var value: String?

        public init(field: String, op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.DateMergeFieldSegment.Op, conditionType: String? = nil, value: String? = nil) {
            self.field = field
            self.op = op
            self.conditionType = conditionType
            self.value = value
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DropdownRadioMergeFieldSegment: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.DropdownRadioMergeFieldSegment.Op
        public var conditionType: String?
        public var value: String?

        public init(field: String, op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.DropdownRadioMergeFieldSegment.Op, conditionType: String? = nil, value: String? = nil) {
            self.field = field
            self.op = op
            self.conditionType = conditionType
            self.value = value
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextOrNumberMergeFieldSegment: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.TextOrNumberMergeFieldSegment.Op
        public var conditionType: String?
        public var value: String?

        public init(field: String, op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.TextOrNumberMergeFieldSegment.Op, conditionType: String? = nil, value: String? = nil) {
            self.field = field
            self.op = op
            self.conditionType = conditionType
            self.value = value
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSegment: Hashable, Sendable, JSON.Coded {
        public var field: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EmailSegment.Field
        public var op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EmailSegment.Op
        public var conditionType: String?
        public var value: String?

        public init(
            field: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EmailSegment.Field,
            op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EmailSegment.Op,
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PredictedGenderSegment: Hashable, Sendable, JSON.Coded {
        public let field: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.PredictedGenderSegment.Field
        public var op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.PredictedGenderSegment.Op
        public var value: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.PredictedGenderSegment.Value
        public var conditionType: String?

        public init(
            op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.PredictedGenderSegment.Op,
            value: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.PredictedGenderSegment.Value,
            conditionType: String? = nil
        ) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .predictedGender
        }

        private init(
            field: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.PredictedGenderSegment.Field,
            op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.PredictedGenderSegment.Op,
            value: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.PredictedGenderSegment.Value,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PredictedAgeSegment: Hashable, Sendable, JSON.Coded {
        public let field: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.PredictedAgeSegment.Field
        public let op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.PredictedAgeSegment.Op
        public var value: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.PredictedAgeSegment.Value
        public var conditionType: String?

        public init(value: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.PredictedAgeSegment.Value, conditionType: String? = nil) {
            self.value = value
            self.conditionType = conditionType
            self.field = .predictedAgeRange
            self.op = .`is`
        }

        private init(
            field: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.PredictedAgeSegment.Field,
            op: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.PredictedAgeSegment.Op,
            value: MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.PredictedAgeSegment.Value,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options.Match {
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

extension MailchimpContracts3.Lists.Segments.Request.Create.Options {
    public enum Conditions: Hashable, Sendable, JSON.Coded {
        indirect case aimSegment(MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.AimSegment)
        indirect case automationSegment(MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.AutomationSegment)
        indirect case pollActivitySegment(MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.PollActivitySegment)
        indirect case conversationSegment(MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.ConversationSegment)
        indirect case dateSegment(MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.DateSegment)
        indirect case emailClientSegment(MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EmailClientSegment)
        indirect case languageSegment(MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.LanguageSegment)
        indirect case memberRatingSegment(MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.MemberRatingSegment)
        indirect case signupSourceSegment(MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SignupSourceSegment)
        indirect case surveyMonkeySegment(MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SurveyMonkeySegment)
        indirect case vipSegment(MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.VipSegment)
        indirect case interestsSegment(MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.InterestsSegment)
        indirect case ecommerceCategorySegment(MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EcommerceCategorySegment)
        indirect case ecommerceNumberSegment(MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EcommerceNumberSegment)
        indirect case ecommercePurchasedSegment(MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EcommercePurchasedSegment)
        indirect case ecommerceSpentSegment(MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EcommerceSpentSegment)
        indirect case ecommercePurchasedStoreSegment(MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EcommercePurchasedStoreSegment)
        indirect case goalActivitySegment(MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.GoalActivitySegment)
        indirect case goalTimestampSegment(MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.GoalTimestampSegment)
        indirect case similarSubscribersSegmentMemberSegment(MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SimilarSubscribersSegmentMemberSegment)
        indirect case staticSegmentMemberSegment(MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.StaticSegmentMemberSegment)
        indirect case locationBasedSegment(MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.LocationBasedSegment)
        indirect case geolocationSegment(MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.GeolocationSegment)
        indirect case usZipCodeSegment(MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.UsZipCodeSegment)
        indirect case unknownLocationBasedSegment(MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.UnknownLocationBasedSegment)
        indirect case zipCodeLocationBasedSegment(MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.ZipCodeLocationBasedSegment)
        indirect case socialProfilesAgeSegment(MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesAgeSegment)
        indirect case socialProfilesGenderSegment(MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesGenderSegment)
        indirect case socialProfilesInfluenceSegment(MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesInfluenceSegment)
        indirect case socialProfilesSocialNetworkSegment(MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesSocialNetworkSegment)
        indirect case socialProfilesSocialNetworkFollowSegment(MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.SocialProfilesSocialNetworkFollowSegment)
        indirect case addressMergeFieldSegment(MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.AddressMergeFieldSegment)
        indirect case addressZipMergeFieldSegment(MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.AddressZipMergeFieldSegment)
        indirect case birthdayMergeFieldSegment(MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.BirthdayMergeFieldSegment)
        indirect case dateMergeFieldSegment(MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.DateMergeFieldSegment)
        indirect case dropdownRadioMergeFieldSegment(MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.DropdownRadioMergeFieldSegment)
        indirect case textOrNumberMergeFieldSegment(MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.TextOrNumberMergeFieldSegment)
        indirect case emailSegment(MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.EmailSegment)
        indirect case predictedGenderSegment(MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.PredictedGenderSegment)
        indirect case predictedAgeSegment(MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.PredictedAgeSegment)
        indirect case newSubscribersPrebuiltSegment(MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions.NewSubscribersPrebuiltSegment)
        case other(JSON)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create.Options {
    public enum Match: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case any
        case all
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Options: Hashable, Sendable, JSON.Coded {
        public var conditions: [MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions]?
        public var match: MailchimpContracts3.Lists.Segments.Request.Create.Options.Match?

        public init(conditions: [MailchimpContracts3.Lists.Segments.Request.Create.Options.Conditions]? = nil, match: MailchimpContracts3.Lists.Segments.Request.Create.Options.Match? = nil) {
            self.conditions = conditions
            self.match = match
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Reply.BatchMembers.Links.Method {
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

extension MailchimpContracts3.Lists.Segments.Reply.BatchMembers.Links {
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

extension MailchimpContracts3.Lists.Segments.Reply.BatchMembers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts3.Lists.Segments.Reply.BatchMembers.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts3.Lists.Segments.Reply.BatchMembers.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Reply.BatchMembers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var emailAddresses: [String]?
        public var error: String?

        public init(emailAddresses: [String]? = nil, error: String? = nil) {
            self.emailAddresses = emailAddresses
            self.error = error
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.AimSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.AimSegment {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.AutomationSegment.Field {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.AutomationSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.AutomationSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case automation
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.AutomationSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case started
        case completed
        case notStarted
        case notCompleted
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.PollActivitySegment.Field {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.PollActivitySegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.PollActivitySegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case poll
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.PollActivitySegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case member
        case notmember
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.ConversationSegment.Field {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.ConversationSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.ConversationSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case conversation
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.ConversationSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case member
        case notmember
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.DateSegment.Field {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.DateSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.DateSegment {
    public enum Field: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case timestampOpt
        case infoChanged
        case ecommDate
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.DateSegment {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EmailClientSegment.Field {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EmailClientSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EmailClientSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case emailClient = "email_client"
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EmailClientSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case clientIs
        case clientNot
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.LanguageSegment.Field {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.LanguageSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.LanguageSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case language
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.LanguageSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case not
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.MemberRatingSegment.Field {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.MemberRatingSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.MemberRatingSegment.Value {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.MemberRatingSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rating
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.MemberRatingSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case not
        case greater
        case less
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.MemberRatingSegment {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SignupSourceSegment.ConditionType {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SignupSourceSegment.Field {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SignupSourceSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SignupSourceSegment {
    public enum ConditionType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signupSource = "SignupSource"
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SignupSourceSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case source
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SignupSourceSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sourceIs
        case sourceNot
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SurveyMonkeySegment.Field {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SurveyMonkeySegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SurveyMonkeySegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case surveyMonkey = "survey_monkey"
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SurveyMonkeySegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case started
        case completed
        case notStarted
        case notCompleted
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.VipSegment.Field {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.VipSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.VipSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gmonkey
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.VipSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case member
        case notmember
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.InterestsSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.InterestsSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case interestcontains
        case interestcontainsall
        case interestnotcontains
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EcommerceCategorySegment.Field {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EcommerceCategorySegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EcommerceCategorySegment {
    public enum Field: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ecommCat
        case ecommProd
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EcommerceCategorySegment {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EcommerceNumberSegment.Field {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EcommerceNumberSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EcommerceNumberSegment.Value {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EcommerceNumberSegment {
    public enum Field: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ecommSpentAvg
        case ecommOrders
        case ecommProdAll
        case ecommAvgOrd
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EcommerceNumberSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case not
        case greater
        case less
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EcommerceNumberSegment {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EcommercePurchasedSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EcommercePurchasedSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case member
        case notmember
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EcommerceSpentSegment.Field {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EcommerceSpentSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EcommerceSpentSegment.Value {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EcommerceSpentSegment {
    public enum Field: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ecommSpentOne
        case ecommSpentAll
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EcommerceSpentSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case greater
        case less
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EcommerceSpentSegment {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EcommercePurchasedStoreSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EcommercePurchasedStoreSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case not
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.GoalActivitySegment.Field {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.GoalActivitySegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.GoalActivitySegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case goal
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.GoalActivitySegment {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.GoalTimestampSegment.Field {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.GoalTimestampSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.GoalTimestampSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case goalLastVisited = "goal_last_visited"
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.GoalTimestampSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case greater
        case less
        case `is`
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SimilarSubscribersSegmentMemberSegment.Field {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SimilarSubscribersSegmentMemberSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SimilarSubscribersSegmentMemberSegment.Value {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SimilarSubscribersSegmentMemberSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fuzzySegment = "fuzzy_segment"
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SimilarSubscribersSegmentMemberSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fuzzyIs
        case fuzzyNot
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SimilarSubscribersSegmentMemberSegment {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.StaticSegmentMemberSegment.Field {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.StaticSegmentMemberSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.StaticSegmentMemberSegment.Value {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.StaticSegmentMemberSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case staticSegment = "static_segment"
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.StaticSegmentMemberSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case staticIs
        case staticNot
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.StaticSegmentMemberSegment {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.LocationBasedSegment.Field {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.LocationBasedSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.LocationBasedSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ipgeo
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.LocationBasedSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ipgeocountry
        case ipgeonotcountry
        case ipgeostate
        case ipgeonotstate
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.GeolocationSegment.Field {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.GeolocationSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.GeolocationSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ipgeo
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.GeolocationSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ipgeoin
        case ipgeonotin
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.UsZipCodeSegment.Field {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.UsZipCodeSegment.Op {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.UsZipCodeSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ipgeo
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.UsZipCodeSegment {
    public enum Op: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ipgeoinzip
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.UnknownLocationBasedSegment.Field {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.UnknownLocationBasedSegment.Op {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.UnknownLocationBasedSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ipgeo
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.UnknownLocationBasedSegment {
    public enum Op: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ipgeounknown
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.ZipCodeLocationBasedSegment.Field {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.ZipCodeLocationBasedSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.ZipCodeLocationBasedSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ipgeo
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.ZipCodeLocationBasedSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ipgeoiszip
        case ipgeonotzip
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesAgeSegment.Field {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesAgeSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesAgeSegment.Value {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesAgeSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case socialAge = "social_age"
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesAgeSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case not
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesAgeSegment {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _1824
        case _2534
        case _3554
        case _55
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesGenderSegment.Field {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesGenderSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesGenderSegment.Value {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesGenderSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case socialGender = "social_gender"
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesGenderSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case not
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesGenderSegment {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case male
        case female
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesInfluenceSegment.Field {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesInfluenceSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesInfluenceSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case socialInfluence = "social_influence"
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesInfluenceSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case not
        case greater
        case less
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesSocialNetworkSegment.Field {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesSocialNetworkSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesSocialNetworkSegment.Value {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesSocialNetworkSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case socialNetwork = "social_network"
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesSocialNetworkSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case member
        case notmember
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesSocialNetworkSegment {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesSocialNetworkFollowSegment.Field {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesSocialNetworkFollowSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesSocialNetworkFollowSegment.Value {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesSocialNetworkFollowSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case socialNetwork = "social_network"
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesSocialNetworkFollowSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case follow
        case notfollow
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesSocialNetworkFollowSegment {
    public enum Value: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case twitterFollow = "twitter_follow"
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.AddressMergeFieldSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.AddressMergeFieldSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contains
        case notcontain
        case blank
        case blankNot
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.AddressZipMergeFieldSegment.Op {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.AddressZipMergeFieldSegment {
    public enum Op: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case geoin
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.BirthdayMergeFieldSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.BirthdayMergeFieldSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case not
        case blank
        case blankNot
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.DateMergeFieldSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.DateMergeFieldSegment {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.DropdownRadioMergeFieldSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.DropdownRadioMergeFieldSegment {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.TextOrNumberMergeFieldSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.TextOrNumberMergeFieldSegment {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EmailSegment.Field {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EmailSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EmailSegment {
    public enum Field: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case merge0
        case email
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EmailSegment {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.PredictedGenderSegment.Field {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.PredictedGenderSegment.Op {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.PredictedGenderSegment.Value {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.PredictedGenderSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case predictedGender = "predicted_gender"
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.PredictedGenderSegment {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case not
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.PredictedGenderSegment {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case male
        case female
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.PredictedAgeSegment.Field {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.PredictedAgeSegment.Op {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.PredictedAgeSegment.Value {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.PredictedAgeSegment {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case predictedAgeRange = "predicted_age_range"
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.PredictedAgeSegment {
    public enum Op: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `is`
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.PredictedAgeSegment {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions {
    public static var coder: Mailchimp.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["field"] == .string("ipgeo") && json["op"] == .string("ipgeoinzip") {
                    return .usZipCodeSegment(try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.UsZipCodeSegment.coder.parse(json: json))
                }
                if json.isObject && json["condition_type"] == .string("SignupSource") && json["field"] == .string("source") {
                    return .signupSourceSegment(try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SignupSourceSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("social_network") && json["value"] == .string("twitter_follow") {
                    return .socialProfilesSocialNetworkFollowSegment(
                        try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesSocialNetworkFollowSegment.coder.parse(json: json)
                    )
                }
                if json.isObject && json["field"] == .string("predicted_age_range") && json["op"] == .string("is") {
                    return .predictedAgeSegment(try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.PredictedAgeSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("ipgeo") && json["op"] == .string("ipgeounknown") {
                    return .unknownLocationBasedSegment(try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.UnknownLocationBasedSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("ipgeo") {
                    do throws(JSON.Error) {
                        return .geolocationSegment(try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.GeolocationSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["op"] == .string("geoin") {
                    return .addressZipMergeFieldSegment(try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.AddressZipMergeFieldSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("automation") {
                    return .automationSegment(try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.AutomationSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("poll") {
                    return .pollActivitySegment(try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.PollActivitySegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("conversation") {
                    return .conversationSegment(try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.ConversationSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("email_client") {
                    return .emailClientSegment(try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EmailClientSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("language") {
                    return .languageSegment(try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.LanguageSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("rating") {
                    return .memberRatingSegment(try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.MemberRatingSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("survey_monkey") {
                    return .surveyMonkeySegment(try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SurveyMonkeySegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("goal") {
                    return .goalActivitySegment(try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.GoalActivitySegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("goal_last_visited") {
                    return .goalTimestampSegment(try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.GoalTimestampSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("fuzzy_segment") {
                    return .similarSubscribersSegmentMemberSegment(
                        try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SimilarSubscribersSegmentMemberSegment.coder.parse(json: json)
                    )
                }
                if json.isObject && json["field"] == .string("static_segment") {
                    return .staticSegmentMemberSegment(try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.StaticSegmentMemberSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("ipgeo") {
                    do throws(JSON.Error) {
                        return .locationBasedSegment(try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.LocationBasedSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["field"] == .string("ipgeo") {
                    return .zipCodeLocationBasedSegment(try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.ZipCodeLocationBasedSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("social_age") {
                    return .socialProfilesAgeSegment(try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesAgeSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("social_gender") {
                    return .socialProfilesGenderSegment(try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesGenderSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("social_influence") {
                    return .socialProfilesInfluenceSegment(try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesInfluenceSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("social_network") {
                    return .socialProfilesSocialNetworkSegment(try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesSocialNetworkSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("predicted_gender") {
                    return .predictedGenderSegment(try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.PredictedGenderSegment.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("gmonkey") {
                    return .vipSegment(try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.VipSegment.coder.parse(json: json))
                }
                if json.isObject && Mailchimp.has(json, ["field", "op", "value"]) {
                    do throws(JSON.Error) {
                        return .dateSegment(try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.DateSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Mailchimp.has(json, ["field", "op", "value"]) {
                    return .ecommerceNumberSegment(try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EcommerceNumberSegment.coder.parse(json: json))
                }
                if json.isObject && Mailchimp.has(json, ["field", "op"]) {
                    do throws(JSON.Error) {
                        return .addressMergeFieldSegment(try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.AddressMergeFieldSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Mailchimp.has(json, ["field", "op"]) {
                    do throws(JSON.Error) {
                        return .birthdayMergeFieldSegment(try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.BirthdayMergeFieldSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Mailchimp.has(json, ["field", "op"]) {
                    do throws(JSON.Error) {
                        return .dateMergeFieldSegment(try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.DateMergeFieldSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Mailchimp.has(json, ["field", "op"]) {
                    do throws(JSON.Error) {
                        return .dropdownRadioMergeFieldSegment(try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.DropdownRadioMergeFieldSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Mailchimp.has(json, ["field", "op"]) {
                    do throws(JSON.Error) {
                        return .textOrNumberMergeFieldSegment(try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.TextOrNumberMergeFieldSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Mailchimp.has(json, ["field", "op"]) {
                    return .emailSegment(try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EmailSegment.coder.parse(json: json))
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .aimSegment(try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.AimSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .interestsSegment(try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.InterestsSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .ecommerceCategorySegment(try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EcommerceCategorySegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .ecommercePurchasedSegment(try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EcommercePurchasedSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .ecommerceSpentSegment(try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EcommerceSpentSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .ecommercePurchasedStoreSegment(try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EcommercePurchasedStoreSegment.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    return .newSubscribersPrebuiltSegment(try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.NewSubscribersPrebuiltSegment.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .aimSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.AimSegment.coder.json(value)
                case .automationSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.AutomationSegment.coder.json(value)
                case .pollActivitySegment(let value): try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.PollActivitySegment.coder.json(value)
                case .conversationSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.ConversationSegment.coder.json(value)
                case .dateSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.DateSegment.coder.json(value)
                case .emailClientSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EmailClientSegment.coder.json(value)
                case .languageSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.LanguageSegment.coder.json(value)
                case .memberRatingSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.MemberRatingSegment.coder.json(value)
                case .signupSourceSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SignupSourceSegment.coder.json(value)
                case .surveyMonkeySegment(let value): try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SurveyMonkeySegment.coder.json(value)
                case .vipSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.VipSegment.coder.json(value)
                case .interestsSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.InterestsSegment.coder.json(value)
                case .ecommerceCategorySegment(let value): try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EcommerceCategorySegment.coder.json(value)
                case .ecommerceNumberSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EcommerceNumberSegment.coder.json(value)
                case .ecommercePurchasedSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EcommercePurchasedSegment.coder.json(value)
                case .ecommerceSpentSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EcommerceSpentSegment.coder.json(value)
                case .ecommercePurchasedStoreSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EcommercePurchasedStoreSegment.coder.json(value)
                case .goalActivitySegment(let value): try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.GoalActivitySegment.coder.json(value)
                case .goalTimestampSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.GoalTimestampSegment.coder.json(value)

                case .similarSubscribersSegmentMemberSegment(let value):
                    try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SimilarSubscribersSegmentMemberSegment.coder.json(value)

                case .staticSegmentMemberSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.StaticSegmentMemberSegment.coder.json(value)
                case .locationBasedSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.LocationBasedSegment.coder.json(value)
                case .geolocationSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.GeolocationSegment.coder.json(value)
                case .usZipCodeSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.UsZipCodeSegment.coder.json(value)
                case .unknownLocationBasedSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.UnknownLocationBasedSegment.coder.json(value)
                case .zipCodeLocationBasedSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.ZipCodeLocationBasedSegment.coder.json(value)
                case .socialProfilesAgeSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesAgeSegment.coder.json(value)
                case .socialProfilesGenderSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesGenderSegment.coder.json(value)
                case .socialProfilesInfluenceSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesInfluenceSegment.coder.json(value)
                case .socialProfilesSocialNetworkSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesSocialNetworkSegment.coder.json(value)

                case .socialProfilesSocialNetworkFollowSegment(let value):
                    try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesSocialNetworkFollowSegment.coder.json(value)

                case .addressMergeFieldSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.AddressMergeFieldSegment.coder.json(value)
                case .addressZipMergeFieldSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.AddressZipMergeFieldSegment.coder.json(value)
                case .birthdayMergeFieldSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.BirthdayMergeFieldSegment.coder.json(value)
                case .dateMergeFieldSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.DateMergeFieldSegment.coder.json(value)
                case .dropdownRadioMergeFieldSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.DropdownRadioMergeFieldSegment.coder.json(value)
                case .textOrNumberMergeFieldSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.TextOrNumberMergeFieldSegment.coder.json(value)
                case .emailSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EmailSegment.coder.json(value)
                case .predictedGenderSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.PredictedGenderSegment.coder.json(value)
                case .predictedAgeSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.PredictedAgeSegment.coder.json(value)
                case .newSubscribersPrebuiltSegment(let value): try MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.NewSubscribersPrebuiltSegment.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AimSegment: Hashable, Sendable, JSON.Coded {
        public var conditionType: String?
        public var field: String?
        public var op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.AimSegment.Op?
        public var value: String?

        public init(conditionType: String? = nil, field: String? = nil, op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.AimSegment.Op? = nil, value: String? = nil) {
            self.conditionType = conditionType
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationSegment: Hashable, Sendable, JSON.Coded {
        public let field: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.AutomationSegment.Field
        public var op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.AutomationSegment.Op
        public var value: String
        public var conditionType: String?

        public init(op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.AutomationSegment.Op, value: String, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .automation
        }

        private init(
            field: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.AutomationSegment.Field,
            op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.AutomationSegment.Op,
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PollActivitySegment: Hashable, Sendable, JSON.Coded {
        public let field: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.PollActivitySegment.Field
        public var op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.PollActivitySegment.Op
        public var value: Double
        public var conditionType: String?

        public init(op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.PollActivitySegment.Op, value: Double, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .poll
        }

        private init(
            field: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.PollActivitySegment.Field,
            op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.PollActivitySegment.Op,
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationSegment: Hashable, Sendable, JSON.Coded {
        public let field: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.ConversationSegment.Field
        public var op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.ConversationSegment.Op
        public var value: String
        public var conditionType: String?

        public init(op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.ConversationSegment.Op, value: String, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .conversation
        }

        private init(
            field: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.ConversationSegment.Field,
            op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.ConversationSegment.Op,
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DateSegment: Hashable, Sendable, JSON.Coded {
        public var field: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.DateSegment.Field
        public var op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.DateSegment.Op
        public var value: String
        public var conditionType: String?
        public var extra: String?

        public init(
            field: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.DateSegment.Field,
            op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.DateSegment.Op,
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailClientSegment: Hashable, Sendable, JSON.Coded {
        public let field: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EmailClientSegment.Field
        public var op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EmailClientSegment.Op
        public var value: String
        public var conditionType: String?

        public init(op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EmailClientSegment.Op, value: String, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .emailClient
        }

        private init(
            field: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EmailClientSegment.Field,
            op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EmailClientSegment.Op,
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LanguageSegment: Hashable, Sendable, JSON.Coded {
        public let field: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.LanguageSegment.Field
        public var op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.LanguageSegment.Op
        public var value: String
        public var conditionType: String?

        public init(op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.LanguageSegment.Op, value: String, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .language
        }

        private init(
            field: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.LanguageSegment.Field,
            op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.LanguageSegment.Op,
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MemberRatingSegment: Hashable, Sendable, JSON.Coded {
        public let field: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.MemberRatingSegment.Field
        public var op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.MemberRatingSegment.Op
        public var value: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.MemberRatingSegment.Value
        public var conditionType: String?

        public init(
            op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.MemberRatingSegment.Op,
            value: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.MemberRatingSegment.Value,
            conditionType: String? = nil
        ) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .rating
        }

        private init(
            field: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.MemberRatingSegment.Field,
            op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.MemberRatingSegment.Op,
            value: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.MemberRatingSegment.Value,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignupSourceSegment: Hashable, Sendable, JSON.Coded {
        public let conditionType: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SignupSourceSegment.ConditionType
        public let field: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SignupSourceSegment.Field
        public var op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SignupSourceSegment.Op
        public var value: String?

        public init(op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SignupSourceSegment.Op, value: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = .signupSource
            self.field = .source
        }

        private init(
            conditionType: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SignupSourceSegment.ConditionType,
            field: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SignupSourceSegment.Field,
            op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SignupSourceSegment.Op,
            value: String?
        ) {
            self.conditionType = conditionType
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SurveyMonkeySegment: Hashable, Sendable, JSON.Coded {
        public let field: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SurveyMonkeySegment.Field
        public var op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SurveyMonkeySegment.Op
        public var value: String
        public var conditionType: String?

        public init(op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SurveyMonkeySegment.Op, value: String, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .surveyMonkey
        }

        private init(
            field: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SurveyMonkeySegment.Field,
            op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SurveyMonkeySegment.Op,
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VipSegment: Hashable, Sendable, JSON.Coded {
        public let field: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.VipSegment.Field
        public var op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.VipSegment.Op
        public var conditionType: String?

        public init(op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.VipSegment.Op, conditionType: String? = nil) {
            self.op = op
            self.conditionType = conditionType
            self.field = .gmonkey
        }

        private init(
            field: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.VipSegment.Field,
            op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.VipSegment.Op,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.conditionType = conditionType
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InterestsSegment: Hashable, Sendable, JSON.Coded {
        public var conditionType: String?
        public var field: String?
        public var op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.InterestsSegment.Op?
        public var value: [String]?

        public init(conditionType: String? = nil, field: String? = nil, op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.InterestsSegment.Op? = nil, value: [String]? = nil) {
            self.conditionType = conditionType
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EcommerceCategorySegment: Hashable, Sendable, JSON.Coded {
        public var conditionType: String?
        public var field: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EcommerceCategorySegment.Field?
        public var op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EcommerceCategorySegment.Op?
        public var value: String?

        public init(
            conditionType: String? = nil,
            field: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EcommerceCategorySegment.Field? = nil,
            op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EcommerceCategorySegment.Op? = nil,
            value: String? = nil
        ) {
            self.conditionType = conditionType
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EcommerceNumberSegment: Hashable, Sendable, JSON.Coded {
        public var field: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EcommerceNumberSegment.Field
        public var op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EcommerceNumberSegment.Op
        public var value: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EcommerceNumberSegment.Value
        public var conditionType: String?

        public init(
            field: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EcommerceNumberSegment.Field,
            op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EcommerceNumberSegment.Op,
            value: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EcommerceNumberSegment.Value,
            conditionType: String? = nil
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EcommercePurchasedSegment: Hashable, Sendable, JSON.Coded {
        public var conditionType: String?
        public var field: String?
        public var op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EcommercePurchasedSegment.Op?

        public init(conditionType: String? = nil, field: String? = nil, op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EcommercePurchasedSegment.Op? = nil) {
            self.conditionType = conditionType
            self.field = field
            self.op = op
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EcommerceSpentSegment: Hashable, Sendable, JSON.Coded {
        public var conditionType: String?
        public var field: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EcommerceSpentSegment.Field?
        public var op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EcommerceSpentSegment.Op?
        public var value: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EcommerceSpentSegment.Value?

        public init(
            conditionType: String? = nil,
            field: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EcommerceSpentSegment.Field? = nil,
            op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EcommerceSpentSegment.Op? = nil,
            value: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EcommerceSpentSegment.Value? = nil
        ) {
            self.conditionType = conditionType
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EcommercePurchasedStoreSegment: Hashable, Sendable, JSON.Coded {
        public var conditionType: String?
        public var field: String?
        public var op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EcommercePurchasedStoreSegment.Op?
        public var value: String?

        public init(
            conditionType: String? = nil,
            field: String? = nil,
            op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EcommercePurchasedStoreSegment.Op? = nil,
            value: String? = nil
        ) {
            self.conditionType = conditionType
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoalActivitySegment: Hashable, Sendable, JSON.Coded {
        public let field: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.GoalActivitySegment.Field
        public var op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.GoalActivitySegment.Op
        public var value: String
        public var conditionType: String?

        public init(op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.GoalActivitySegment.Op, value: String, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .goal
        }

        private init(
            field: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.GoalActivitySegment.Field,
            op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.GoalActivitySegment.Op,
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoalTimestampSegment: Hashable, Sendable, JSON.Coded {
        public let field: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.GoalTimestampSegment.Field
        public var op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.GoalTimestampSegment.Op
        public var value: String
        public var conditionType: String?

        public init(op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.GoalTimestampSegment.Op, value: String, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .goalLastVisited
        }

        private init(
            field: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.GoalTimestampSegment.Field,
            op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.GoalTimestampSegment.Op,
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SimilarSubscribersSegmentMemberSegment: Hashable, Sendable, JSON.Coded {
        public let field: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SimilarSubscribersSegmentMemberSegment.Field
        public var op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SimilarSubscribersSegmentMemberSegment.Op
        public var value: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SimilarSubscribersSegmentMemberSegment.Value
        public var conditionType: String?

        public init(
            op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SimilarSubscribersSegmentMemberSegment.Op,
            value: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SimilarSubscribersSegmentMemberSegment.Value,
            conditionType: String? = nil
        ) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .fuzzySegment
        }

        private init(
            field: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SimilarSubscribersSegmentMemberSegment.Field,
            op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SimilarSubscribersSegmentMemberSegment.Op,
            value: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SimilarSubscribersSegmentMemberSegment.Value,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StaticSegmentMemberSegment: Hashable, Sendable, JSON.Coded {
        public let field: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.StaticSegmentMemberSegment.Field
        public var op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.StaticSegmentMemberSegment.Op
        public var value: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.StaticSegmentMemberSegment.Value
        public var conditionType: String?

        public init(
            op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.StaticSegmentMemberSegment.Op,
            value: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.StaticSegmentMemberSegment.Value,
            conditionType: String? = nil
        ) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .staticSegment
        }

        private init(
            field: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.StaticSegmentMemberSegment.Field,
            op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.StaticSegmentMemberSegment.Op,
            value: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.StaticSegmentMemberSegment.Value,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LocationBasedSegment: Hashable, Sendable, JSON.Coded {
        public let field: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.LocationBasedSegment.Field
        public var op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.LocationBasedSegment.Op
        public var value: String
        public var conditionType: String?

        public init(op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.LocationBasedSegment.Op, value: String, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .ipgeo
        }

        private init(
            field: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.LocationBasedSegment.Field,
            op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.LocationBasedSegment.Op,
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GeolocationSegment: Hashable, Sendable, JSON.Coded {
        public var addr: String
        public let field: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.GeolocationSegment.Field
        public var lat: String
        public var lng: String
        public var op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.GeolocationSegment.Op
        public var value: Int64
        public var conditionType: String?

        public init(
            addr: String,
            lat: String,
            lng: String,
            op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.GeolocationSegment.Op,
            value: Int64,
            conditionType: String? = nil
        ) {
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
            field: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.GeolocationSegment.Field,
            lat: String,
            lng: String,
            op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.GeolocationSegment.Op,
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsZipCodeSegment: Hashable, Sendable, JSON.Coded {
        public var extra: Int64
        public let field: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.UsZipCodeSegment.Field
        public let op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.UsZipCodeSegment.Op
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
            field: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.UsZipCodeSegment.Field,
            op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.UsZipCodeSegment.Op,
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnknownLocationBasedSegment: Hashable, Sendable, JSON.Coded {
        public let field: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.UnknownLocationBasedSegment.Field
        public let op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.UnknownLocationBasedSegment.Op
        public var conditionType: String?

        public init(conditionType: String? = nil) {
            self.conditionType = conditionType
            self.field = .ipgeo
            self.op = .ipgeounknown
        }

        private init(
            field: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.UnknownLocationBasedSegment.Field,
            op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.UnknownLocationBasedSegment.Op,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.conditionType = conditionType
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZipCodeLocationBasedSegment: Hashable, Sendable, JSON.Coded {
        public let field: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.ZipCodeLocationBasedSegment.Field
        public var op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.ZipCodeLocationBasedSegment.Op
        public var value: Int64
        public var conditionType: String?

        public init(op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.ZipCodeLocationBasedSegment.Op, value: Int64, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .ipgeo
        }

        private init(
            field: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.ZipCodeLocationBasedSegment.Field,
            op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.ZipCodeLocationBasedSegment.Op,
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SocialProfilesAgeSegment: Hashable, Sendable, JSON.Coded {
        public let field: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesAgeSegment.Field
        public var op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesAgeSegment.Op
        public var value: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesAgeSegment.Value
        public var conditionType: String?

        public init(
            op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesAgeSegment.Op,
            value: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesAgeSegment.Value,
            conditionType: String? = nil
        ) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .socialAge
        }

        private init(
            field: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesAgeSegment.Field,
            op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesAgeSegment.Op,
            value: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesAgeSegment.Value,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SocialProfilesGenderSegment: Hashable, Sendable, JSON.Coded {
        public let field: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesGenderSegment.Field
        public var op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesGenderSegment.Op
        public var value: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesGenderSegment.Value
        public var conditionType: String?

        public init(
            op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesGenderSegment.Op,
            value: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesGenderSegment.Value,
            conditionType: String? = nil
        ) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .socialGender
        }

        private init(
            field: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesGenderSegment.Field,
            op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesGenderSegment.Op,
            value: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesGenderSegment.Value,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SocialProfilesInfluenceSegment: Hashable, Sendable, JSON.Coded {
        public let field: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesInfluenceSegment.Field
        public var op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesInfluenceSegment.Op
        public var value: Double
        public var conditionType: String?

        public init(op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesInfluenceSegment.Op, value: Double, conditionType: String? = nil) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .socialInfluence
        }

        private init(
            field: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesInfluenceSegment.Field,
            op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesInfluenceSegment.Op,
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SocialProfilesSocialNetworkSegment: Hashable, Sendable, JSON.Coded {
        public let field: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesSocialNetworkSegment.Field
        public var op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesSocialNetworkSegment.Op
        public var value: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesSocialNetworkSegment.Value
        public var conditionType: String?

        public init(
            op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesSocialNetworkSegment.Op,
            value: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesSocialNetworkSegment.Value,
            conditionType: String? = nil
        ) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .socialNetwork
        }

        private init(
            field: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesSocialNetworkSegment.Field,
            op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesSocialNetworkSegment.Op,
            value: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesSocialNetworkSegment.Value,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SocialProfilesSocialNetworkFollowSegment: Hashable, Sendable, JSON.Coded {
        public let field: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesSocialNetworkFollowSegment.Field
        public var op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesSocialNetworkFollowSegment.Op
        public let value: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesSocialNetworkFollowSegment.Value
        public var conditionType: String?

        public init(op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesSocialNetworkFollowSegment.Op, conditionType: String? = nil) {
            self.op = op
            self.conditionType = conditionType
            self.field = .socialNetwork
            self.value = .twitterFollow
        }

        private init(
            field: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesSocialNetworkFollowSegment.Field,
            op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesSocialNetworkFollowSegment.Op,
            value: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesSocialNetworkFollowSegment.Value,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddressMergeFieldSegment: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.AddressMergeFieldSegment.Op
        public var conditionType: String?
        public var value: String?

        public init(field: String, op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.AddressMergeFieldSegment.Op, conditionType: String? = nil, value: String? = nil) {
            self.field = field
            self.op = op
            self.conditionType = conditionType
            self.value = value
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddressZipMergeFieldSegment: Hashable, Sendable, JSON.Coded {
        public var extra: String
        public var field: String
        public let op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.AddressZipMergeFieldSegment.Op
        public var value: String
        public var conditionType: String?

        public init(extra: String, field: String, value: String, conditionType: String? = nil) {
            self.extra = extra
            self.field = field
            self.value = value
            self.conditionType = conditionType
            self.op = .geoin
        }

        private init(extra: String, field: String, op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.AddressZipMergeFieldSegment.Op, value: String, conditionType: String?) {
            self.extra = extra
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BirthdayMergeFieldSegment: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.BirthdayMergeFieldSegment.Op
        public var conditionType: String?
        public var value: String?

        public init(field: String, op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.BirthdayMergeFieldSegment.Op, conditionType: String? = nil, value: String? = nil) {
            self.field = field
            self.op = op
            self.conditionType = conditionType
            self.value = value
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DateMergeFieldSegment: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.DateMergeFieldSegment.Op
        public var conditionType: String?
        public var value: String?

        public init(field: String, op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.DateMergeFieldSegment.Op, conditionType: String? = nil, value: String? = nil) {
            self.field = field
            self.op = op
            self.conditionType = conditionType
            self.value = value
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DropdownRadioMergeFieldSegment: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.DropdownRadioMergeFieldSegment.Op
        public var conditionType: String?
        public var value: String?

        public init(field: String, op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.DropdownRadioMergeFieldSegment.Op, conditionType: String? = nil, value: String? = nil) {
            self.field = field
            self.op = op
            self.conditionType = conditionType
            self.value = value
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextOrNumberMergeFieldSegment: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.TextOrNumberMergeFieldSegment.Op
        public var conditionType: String?
        public var value: String?

        public init(field: String, op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.TextOrNumberMergeFieldSegment.Op, conditionType: String? = nil, value: String? = nil) {
            self.field = field
            self.op = op
            self.conditionType = conditionType
            self.value = value
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSegment: Hashable, Sendable, JSON.Coded {
        public var field: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EmailSegment.Field
        public var op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EmailSegment.Op
        public var conditionType: String?
        public var value: String?

        public init(
            field: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EmailSegment.Field,
            op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EmailSegment.Op,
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PredictedGenderSegment: Hashable, Sendable, JSON.Coded {
        public let field: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.PredictedGenderSegment.Field
        public var op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.PredictedGenderSegment.Op
        public var value: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.PredictedGenderSegment.Value
        public var conditionType: String?

        public init(
            op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.PredictedGenderSegment.Op,
            value: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.PredictedGenderSegment.Value,
            conditionType: String? = nil
        ) {
            self.op = op
            self.value = value
            self.conditionType = conditionType
            self.field = .predictedGender
        }

        private init(
            field: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.PredictedGenderSegment.Field,
            op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.PredictedGenderSegment.Op,
            value: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.PredictedGenderSegment.Value,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PredictedAgeSegment: Hashable, Sendable, JSON.Coded {
        public let field: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.PredictedAgeSegment.Field
        public let op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.PredictedAgeSegment.Op
        public var value: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.PredictedAgeSegment.Value
        public var conditionType: String?

        public init(value: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.PredictedAgeSegment.Value, conditionType: String? = nil) {
            self.value = value
            self.conditionType = conditionType
            self.field = .predictedAgeRange
            self.op = .`is`
        }

        private init(
            field: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.PredictedAgeSegment.Field,
            op: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.PredictedAgeSegment.Op,
            value: MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.PredictedAgeSegment.Value,
            conditionType: String?
        ) {
            self.field = field
            self.op = op
            self.value = value
            self.conditionType = conditionType
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options.Match {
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

extension MailchimpContracts3.Lists.Segments.Request.Update.Options {
    public enum Conditions: Hashable, Sendable, JSON.Coded {
        indirect case aimSegment(MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.AimSegment)
        indirect case automationSegment(MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.AutomationSegment)
        indirect case pollActivitySegment(MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.PollActivitySegment)
        indirect case conversationSegment(MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.ConversationSegment)
        indirect case dateSegment(MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.DateSegment)
        indirect case emailClientSegment(MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EmailClientSegment)
        indirect case languageSegment(MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.LanguageSegment)
        indirect case memberRatingSegment(MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.MemberRatingSegment)
        indirect case signupSourceSegment(MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SignupSourceSegment)
        indirect case surveyMonkeySegment(MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SurveyMonkeySegment)
        indirect case vipSegment(MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.VipSegment)
        indirect case interestsSegment(MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.InterestsSegment)
        indirect case ecommerceCategorySegment(MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EcommerceCategorySegment)
        indirect case ecommerceNumberSegment(MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EcommerceNumberSegment)
        indirect case ecommercePurchasedSegment(MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EcommercePurchasedSegment)
        indirect case ecommerceSpentSegment(MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EcommerceSpentSegment)
        indirect case ecommercePurchasedStoreSegment(MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EcommercePurchasedStoreSegment)
        indirect case goalActivitySegment(MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.GoalActivitySegment)
        indirect case goalTimestampSegment(MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.GoalTimestampSegment)
        indirect case similarSubscribersSegmentMemberSegment(MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SimilarSubscribersSegmentMemberSegment)
        indirect case staticSegmentMemberSegment(MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.StaticSegmentMemberSegment)
        indirect case locationBasedSegment(MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.LocationBasedSegment)
        indirect case geolocationSegment(MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.GeolocationSegment)
        indirect case usZipCodeSegment(MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.UsZipCodeSegment)
        indirect case unknownLocationBasedSegment(MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.UnknownLocationBasedSegment)
        indirect case zipCodeLocationBasedSegment(MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.ZipCodeLocationBasedSegment)
        indirect case socialProfilesAgeSegment(MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesAgeSegment)
        indirect case socialProfilesGenderSegment(MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesGenderSegment)
        indirect case socialProfilesInfluenceSegment(MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesInfluenceSegment)
        indirect case socialProfilesSocialNetworkSegment(MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesSocialNetworkSegment)
        indirect case socialProfilesSocialNetworkFollowSegment(MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.SocialProfilesSocialNetworkFollowSegment)
        indirect case addressMergeFieldSegment(MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.AddressMergeFieldSegment)
        indirect case addressZipMergeFieldSegment(MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.AddressZipMergeFieldSegment)
        indirect case birthdayMergeFieldSegment(MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.BirthdayMergeFieldSegment)
        indirect case dateMergeFieldSegment(MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.DateMergeFieldSegment)
        indirect case dropdownRadioMergeFieldSegment(MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.DropdownRadioMergeFieldSegment)
        indirect case textOrNumberMergeFieldSegment(MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.TextOrNumberMergeFieldSegment)
        indirect case emailSegment(MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.EmailSegment)
        indirect case predictedGenderSegment(MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.PredictedGenderSegment)
        indirect case predictedAgeSegment(MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.PredictedAgeSegment)
        indirect case newSubscribersPrebuiltSegment(MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions.NewSubscribersPrebuiltSegment)
        case other(JSON)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update.Options {
    public enum Match: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case any
        case all
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Segments.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Options: Hashable, Sendable, JSON.Coded {
        public var conditions: [MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions]?
        public var match: MailchimpContracts3.Lists.Segments.Request.Update.Options.Match?

        public init(conditions: [MailchimpContracts3.Lists.Segments.Request.Update.Options.Conditions]? = nil, match: MailchimpContracts3.Lists.Segments.Request.Update.Options.Match? = nil) {
            self.conditions = conditions
            self.match = match
        }
    }
}
