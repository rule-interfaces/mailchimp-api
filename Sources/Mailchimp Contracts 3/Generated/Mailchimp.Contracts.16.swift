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
    public struct Members: Members.Interface, Sendable {
        public protocol Interface {
            var actions: MailchimpContracts3.Lists.Members.Actions { get }
            var activity: MailchimpContracts3.Lists.Members.Activity { get }
            var activityFeed: MailchimpContracts3.Lists.Members.ActivityFeed { get }
            var events: MailchimpContracts3.Lists.Members.Events { get }
            var goals: MailchimpContracts3.Lists.Members.Goals { get }
            var notes: MailchimpContracts3.Lists.Members.Notes { get }
            var tags: MailchimpContracts3.Lists.Members.Tags { get }
            func list(listId: String, _ query: MailchimpContracts3.Lists.Members.Request.ListQuery) async throws(Mailchimp.Failure) -> MailchimpContracts3.Lists.Members.Reply.List
            func create(
                listId: String,
                _ query: MailchimpContracts3.Lists.Members.Request.CreateQuery,
                _ request: MailchimpContracts3.Lists.Members.Request.Create
            ) async throws(Mailchimp.Failure) -> Mailchimp.ListMembers
            func get(listId: String, subscriberHash: String, _ query: MailchimpContracts3.Lists.Members.Request.GetQuery) async throws(Mailchimp.Failure) -> Mailchimp.ListMembers
            func upsert(
                listId: String,
                subscriberHash: String,
                _ query: MailchimpContracts3.Lists.Members.Request.UpsertQuery,
                _ request: MailchimpContracts3.Lists.Members.Request.Upsert
            ) async throws(Mailchimp.Failure) -> Mailchimp.ListMembers
            func update(
                listId: String,
                subscriberHash: String,
                _ query: MailchimpContracts3.Lists.Members.Request.UpdateQuery,
                _ request: MailchimpContracts3.Lists.Members.Request.Update
            ) async throws(Mailchimp.Failure) -> Mailchimp.ListMembers
            func delete(listId: String, subscriberHash: String) async throws(Mailchimp.Failure)
        }
    }
}

extension MailchimpContracts3.Lists.Members: HTTP.Interface {}

extension MailchimpContracts3.Lists.Members.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/lists"
        \.listId
        "members"
        HTTP.Query.form(MailchimpContracts3.Lists.Members.Request.ListQuery.self)
    }
}

extension MailchimpContracts3.Lists.Members.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "3.0/lists"
        \.listId
        "members"
        HTTP.Query.form(MailchimpContracts3.Lists.Members.Request.CreateQuery.self)
        HTTP.Body.json(MailchimpContracts3.Lists.Members.Request.Create.self)
    }
}

extension MailchimpContracts3.Lists.Members.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/lists"
        \.listId
        "members"
        \.subscriberHash
        HTTP.Query.form(MailchimpContracts3.Lists.Members.Request.GetQuery.self)
    }
}

extension MailchimpContracts3.Lists.Members.Upsert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "3.0/lists"
        \.listId
        "members"
        \.subscriberHash
        HTTP.Query.form(MailchimpContracts3.Lists.Members.Request.UpsertQuery.self)
        HTTP.Body.json(MailchimpContracts3.Lists.Members.Request.Upsert.self)
    }
}

extension MailchimpContracts3.Lists.Members.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "3.0/lists"
        \.listId
        "members"
        \.subscriberHash
        HTTP.Query.form(MailchimpContracts3.Lists.Members.Request.UpdateQuery.self)
        HTTP.Body.json(MailchimpContracts3.Lists.Members.Request.Update.self)
    }
}

extension MailchimpContracts3.Lists.Members.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "3.0/lists"
        \.listId
        "members"
        \.subscriberHash
    }
}

extension MailchimpContracts3.Lists.Members {
    public enum Request {}
}

extension MailchimpContracts3.Lists.Members.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: Mailchimp.Joined<String>?
        public var excludeFields: Mailchimp.Joined<String>?
        public var count: Int64?
        public var offset: Int64?
        public var emailType: String?
        public var status: MailchimpContracts3.Lists.Members.Request.ListQuery.Status?
        public var sinceTimestampOpt: String?
        public var beforeTimestampOpt: String?
        public var sinceLastChanged: String?
        public var beforeLastChanged: String?
        public var uniqueEmailId: String?
        public var vipOnly: Bool?
        public var interestCategoryId: String?
        public var interestIds: String?
        public var interestMatch: MailchimpContracts3.Lists.Members.Request.ListQuery.InterestMatch?
        public var sortField: MailchimpContracts3.Lists.Members.Request.ListQuery.SortField?
        public var sortDir: MailchimpContracts3.Lists.Members.Request.ListQuery.SortDir?
        public var sinceLastCampaign: Bool?
        public var unsubscribedSince: String?

        public init(
            fields: Mailchimp.Joined<String>? = nil,
            excludeFields: Mailchimp.Joined<String>? = nil,
            count: Int64? = nil,
            offset: Int64? = nil,
            emailType: String? = nil,
            status: MailchimpContracts3.Lists.Members.Request.ListQuery.Status? = nil,
            sinceTimestampOpt: String? = nil,
            beforeTimestampOpt: String? = nil,
            sinceLastChanged: String? = nil,
            beforeLastChanged: String? = nil,
            uniqueEmailId: String? = nil,
            vipOnly: Bool? = nil,
            interestCategoryId: String? = nil,
            interestIds: String? = nil,
            interestMatch: MailchimpContracts3.Lists.Members.Request.ListQuery.InterestMatch? = nil,
            sortField: MailchimpContracts3.Lists.Members.Request.ListQuery.SortField? = nil,
            sortDir: MailchimpContracts3.Lists.Members.Request.ListQuery.SortDir? = nil,
            sinceLastCampaign: Bool? = nil,
            unsubscribedSince: String? = nil
        ) {
            self.fields = fields
            self.excludeFields = excludeFields
            self.count = count
            self.offset = offset
            self.emailType = emailType
            self.status = status
            self.sinceTimestampOpt = sinceTimestampOpt
            self.beforeTimestampOpt = beforeTimestampOpt
            self.sinceLastChanged = sinceLastChanged
            self.beforeLastChanged = beforeLastChanged
            self.uniqueEmailId = uniqueEmailId
            self.vipOnly = vipOnly
            self.interestCategoryId = interestCategoryId
            self.interestIds = interestIds
            self.interestMatch = interestMatch
            self.sortField = sortField
            self.sortDir = sortDir
            self.sinceLastCampaign = sinceLastCampaign
            self.unsubscribedSince = unsubscribedSince
        }
    }
}

extension MailchimpContracts3.Lists.Members.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var skipMergeValidation: Bool?

        public init(skipMergeValidation: Bool? = nil) {
            self.skipMergeValidation = skipMergeValidation
        }
    }
}

extension MailchimpContracts3.Lists.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var emailAddress: String
        public var status: MailchimpContracts3.Lists.Members.Request.Create.Status
        public var emailType: String?
        public var interests: [String: Bool]?
        public var ipOpt: String?
        public var ipSignup: String?
        public var language: String?
        public var location: MailchimpContracts3.Lists.Members.Request.Create.Location?
        public var marketingPermissions: [MailchimpContracts3.Lists.Members.Request.Create.MarketingPermissions]?
        public var mergeFields: [String: MailchimpContracts3.Lists.Members.Request.Create.MergeFields]?
        public var tags: [String]?
        public var timestampOpt: MailchimpContracts3.Lists.Members.Request.Create.TimestampOpt?
        public var timestampSignup: MailchimpContracts3.Lists.Members.Request.Create.TimestampSignup?
        public var vip: Bool?

        public init(
            emailAddress: String,
            status: MailchimpContracts3.Lists.Members.Request.Create.Status,
            emailType: String? = nil,
            interests: [String: Bool]? = nil,
            ipOpt: String? = nil,
            ipSignup: String? = nil,
            language: String? = nil,
            location: MailchimpContracts3.Lists.Members.Request.Create.Location? = nil,
            marketingPermissions: [MailchimpContracts3.Lists.Members.Request.Create.MarketingPermissions]? = nil,
            mergeFields: [String: MailchimpContracts3.Lists.Members.Request.Create.MergeFields]? = nil,
            tags: [String]? = nil,
            timestampOpt: MailchimpContracts3.Lists.Members.Request.Create.TimestampOpt? = nil,
            timestampSignup: MailchimpContracts3.Lists.Members.Request.Create.TimestampSignup? = nil,
            vip: Bool? = nil
        ) {
            self.emailAddress = emailAddress
            self.status = status
            self.emailType = emailType
            self.interests = interests
            self.ipOpt = ipOpt
            self.ipSignup = ipSignup
            self.language = language
            self.location = location
            self.marketingPermissions = marketingPermissions
            self.mergeFields = mergeFields
            self.tags = tags
            self.timestampOpt = timestampOpt
            self.timestampSignup = timestampSignup
            self.vip = vip
        }
    }
}

extension MailchimpContracts3.Lists.Members.Request {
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

extension MailchimpContracts3.Lists.Members.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpsertQuery: Hashable, Sendable, Form.Coded {
        public var skipMergeValidation: Bool?

        public init(skipMergeValidation: Bool? = nil) {
            self.skipMergeValidation = skipMergeValidation
        }
    }
}

extension MailchimpContracts3.Lists.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upsert: Hashable, Sendable, JSON.Coded {
        public var emailAddress: String
        public var emailType: String?
        public var interests: [String: Bool]?
        public var ipOpt: String?
        public var ipSignup: String?
        public var language: String?
        public var location: MailchimpContracts3.Lists.Members.Request.Upsert.Location?
        public var marketingPermissions: [MailchimpContracts3.Lists.Members.Request.Upsert.MarketingPermissions]?
        public var mergeFields: [String: MailchimpContracts3.Lists.Members.Request.Upsert.MergeFields]?
        public var status: MailchimpContracts3.Lists.Members.Request.Upsert.Status?
        public var statusIfNew: MailchimpContracts3.Lists.Members.Request.Upsert.StatusIfNew?
        public var tags: [String]?
        public var timestampOpt: MailchimpContracts3.Lists.Members.Request.Upsert.TimestampOpt?
        public var timestampSignup: MailchimpContracts3.Lists.Members.Request.Upsert.TimestampSignup?
        public var vip: Bool?

        public init(
            emailAddress: String,
            emailType: String? = nil,
            interests: [String: Bool]? = nil,
            ipOpt: String? = nil,
            ipSignup: String? = nil,
            language: String? = nil,
            location: MailchimpContracts3.Lists.Members.Request.Upsert.Location? = nil,
            marketingPermissions: [MailchimpContracts3.Lists.Members.Request.Upsert.MarketingPermissions]? = nil,
            mergeFields: [String: MailchimpContracts3.Lists.Members.Request.Upsert.MergeFields]? = nil,
            status: MailchimpContracts3.Lists.Members.Request.Upsert.Status? = nil,
            statusIfNew: MailchimpContracts3.Lists.Members.Request.Upsert.StatusIfNew? = nil,
            tags: [String]? = nil,
            timestampOpt: MailchimpContracts3.Lists.Members.Request.Upsert.TimestampOpt? = nil,
            timestampSignup: MailchimpContracts3.Lists.Members.Request.Upsert.TimestampSignup? = nil,
            vip: Bool? = nil
        ) {
            self.emailAddress = emailAddress
            self.emailType = emailType
            self.interests = interests
            self.ipOpt = ipOpt
            self.ipSignup = ipSignup
            self.language = language
            self.location = location
            self.marketingPermissions = marketingPermissions
            self.mergeFields = mergeFields
            self.status = status
            self.statusIfNew = statusIfNew
            self.tags = tags
            self.timestampOpt = timestampOpt
            self.timestampSignup = timestampSignup
            self.vip = vip
        }
    }
}

extension MailchimpContracts3.Lists.Members.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var skipMergeValidation: Bool?

        public init(skipMergeValidation: Bool? = nil) {
            self.skipMergeValidation = skipMergeValidation
        }
    }
}

extension MailchimpContracts3.Lists.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var emailAddress: String?
        public var emailType: String?
        public var interests: [String: Bool]?
        public var ipOpt: String?
        public var ipSignup: String?
        public var language: String?
        public var location: MailchimpContracts3.Lists.Members.Request.Update.Location?
        public var marketingPermissions: [MailchimpContracts3.Lists.Members.Request.Update.MarketingPermissions]?
        public var mergeFields: [String: MailchimpContracts3.Lists.Members.Request.Update.MergeFields]?
        public var status: MailchimpContracts3.Lists.Members.Request.Update.Status?
        public var timestampOpt: MailchimpContracts3.Lists.Members.Request.Update.TimestampOpt?
        public var timestampSignup: MailchimpContracts3.Lists.Members.Request.Update.TimestampSignup?
        public var vip: Bool?

        public init(
            emailAddress: String? = nil,
            emailType: String? = nil,
            interests: [String: Bool]? = nil,
            ipOpt: String? = nil,
            ipSignup: String? = nil,
            language: String? = nil,
            location: MailchimpContracts3.Lists.Members.Request.Update.Location? = nil,
            marketingPermissions: [MailchimpContracts3.Lists.Members.Request.Update.MarketingPermissions]? = nil,
            mergeFields: [String: MailchimpContracts3.Lists.Members.Request.Update.MergeFields]? = nil,
            status: MailchimpContracts3.Lists.Members.Request.Update.Status? = nil,
            timestampOpt: MailchimpContracts3.Lists.Members.Request.Update.TimestampOpt? = nil,
            timestampSignup: MailchimpContracts3.Lists.Members.Request.Update.TimestampSignup? = nil,
            vip: Bool? = nil
        ) {
            self.emailAddress = emailAddress
            self.emailType = emailType
            self.interests = interests
            self.ipOpt = ipOpt
            self.ipSignup = ipSignup
            self.language = language
            self.location = location
            self.marketingPermissions = marketingPermissions
            self.mergeFields = mergeFields
            self.status = status
            self.timestampOpt = timestampOpt
            self.timestampSignup = timestampSignup
            self.vip = vip
        }
    }
}

extension MailchimpContracts3.Lists.Members {
    public enum Reply {}
}

extension MailchimpContracts3.Lists.Members.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts3.Lists.Members.Reply.List.Links]?
        public var listId: String?
        public var members: [Mailchimp.ListMembers]?
        public var totalItems: Int64?

        public init(links: [MailchimpContracts3.Lists.Members.Reply.List.Links]? = nil, listId: String? = nil, members: [Mailchimp.ListMembers]? = nil, totalItems: Int64? = nil) {
            self.links = links
            self.listId = listId
            self.members = members
            self.totalItems = totalItems
        }
    }
}

extension MailchimpContracts3.Lists.Members.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Members.Request.ListQuery.InterestMatch {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Members.Request.ListQuery.SortField {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Members.Request.ListQuery.SortDir {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Members.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case subscribed
        case unsubscribed
        case cleaned
        case pending
        case transactional
        case archived
    }
}

extension MailchimpContracts3.Lists.Members.Request.ListQuery {
    public enum InterestMatch: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case any
        case all
        case none
    }
}

extension MailchimpContracts3.Lists.Members.Request.ListQuery {
    public enum SortField: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case timestampOpt = "timestamp_opt"
        case timestampSignup = "timestamp_signup"
        case lastChanged = "last_changed"
    }
}

extension MailchimpContracts3.Lists.Members.Request.ListQuery {
    public enum SortDir: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case desc = "DESC"
    }
}

extension MailchimpContracts3.Lists.Members.Reply.List.Links.Method {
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

extension MailchimpContracts3.Lists.Members.Reply.List.Links {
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

extension MailchimpContracts3.Lists.Members.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts3.Lists.Members.Reply.List.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts3.Lists.Members.Reply.List.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension MailchimpContracts3.Lists.Members.Request.Create.Location.Latitude {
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

extension MailchimpContracts3.Lists.Members.Request.Create.Location.Longitude {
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

extension MailchimpContracts3.Lists.Members.Request.Create.Location {
    public enum Latitude: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension MailchimpContracts3.Lists.Members.Request.Create.Location {
    public enum Longitude: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension MailchimpContracts3.Lists.Members.Request.Create.MergeFields {
    public static var coder: Mailchimp.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Mailchimp.has(json, ["addr1", "city", "state", "zip"]) {
                    return .object(try MailchimpContracts3.Lists.Members.Request.Create.MergeFields.Object.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try MailchimpContracts3.Lists.Members.Request.Create.MergeFields.Object.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MailchimpContracts3.Lists.Members.Request.Create.MergeFields {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var addr1: String
        public var city: String
        public var state: String
        public var zip: String
        public var addr2: String?
        public var country: String?

        public init(addr1: String, city: String, state: String, zip: String, addr2: String? = nil, country: String? = nil) {
            self.addr1 = addr1
            self.city = city
            self.state = state
            self.zip = zip
            self.addr2 = addr2
            self.country = country
        }
    }
}

extension MailchimpContracts3.Lists.Members.Request.Create.Status {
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

extension MailchimpContracts3.Lists.Members.Request.Create.TimestampOpt {
    public static var coder: Mailchimp.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .text(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .text2(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .text2(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MailchimpContracts3.Lists.Members.Request.Create.TimestampSignup {
    public static var coder: Mailchimp.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .text(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .text2(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .text2(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MailchimpContracts3.Lists.Members.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Location: Hashable, Sendable, JSON.Coded {
        public var latitude: MailchimpContracts3.Lists.Members.Request.Create.Location.Latitude?
        public var longitude: MailchimpContracts3.Lists.Members.Request.Create.Location.Longitude?

        public init(latitude: MailchimpContracts3.Lists.Members.Request.Create.Location.Latitude? = nil, longitude: MailchimpContracts3.Lists.Members.Request.Create.Location.Longitude? = nil) {
            self.latitude = latitude
            self.longitude = longitude
        }
    }
}

extension MailchimpContracts3.Lists.Members.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MarketingPermissions: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var marketingPermissionId: String?

        public init(enabled: Bool? = nil, marketingPermissionId: String? = nil) {
            self.enabled = enabled
            self.marketingPermissionId = marketingPermissionId
        }
    }
}

extension MailchimpContracts3.Lists.Members.Request.Create {
    public enum MergeFields: Hashable, Sendable, JSON.Coded {
        indirect case object(MailchimpContracts3.Lists.Members.Request.Create.MergeFields.Object)
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension MailchimpContracts3.Lists.Members.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case subscribed
        case unsubscribed
        case cleaned
        case pending
        case transactional
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Members.Request.Create {
    public enum TimestampOpt: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case text2(String)
        case other(JSON)
    }
}

extension MailchimpContracts3.Lists.Members.Request.Create {
    public enum TimestampSignup: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case text2(String)
        case other(JSON)
    }
}

extension MailchimpContracts3.Lists.Members.Request.Upsert.Location.Latitude {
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

extension MailchimpContracts3.Lists.Members.Request.Upsert.Location.Longitude {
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

extension MailchimpContracts3.Lists.Members.Request.Upsert.Location {
    public enum Latitude: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension MailchimpContracts3.Lists.Members.Request.Upsert.Location {
    public enum Longitude: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension MailchimpContracts3.Lists.Members.Request.Upsert.MergeFields {
    public static var coder: Mailchimp.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Mailchimp.has(json, ["addr1", "city", "state", "zip"]) {
                    return .object(try MailchimpContracts3.Lists.Members.Request.Upsert.MergeFields.Object.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try MailchimpContracts3.Lists.Members.Request.Upsert.MergeFields.Object.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MailchimpContracts3.Lists.Members.Request.Upsert.MergeFields {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var addr1: String
        public var city: String
        public var state: String
        public var zip: String
        public var addr2: String?
        public var country: String?

        public init(addr1: String, city: String, state: String, zip: String, addr2: String? = nil, country: String? = nil) {
            self.addr1 = addr1
            self.city = city
            self.state = state
            self.zip = zip
            self.addr2 = addr2
            self.country = country
        }
    }
}

extension MailchimpContracts3.Lists.Members.Request.Upsert.Status {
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

extension MailchimpContracts3.Lists.Members.Request.Upsert.StatusIfNew {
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

extension MailchimpContracts3.Lists.Members.Request.Upsert.TimestampOpt {
    public static var coder: Mailchimp.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .text(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .text2(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .text2(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MailchimpContracts3.Lists.Members.Request.Upsert.TimestampSignup {
    public static var coder: Mailchimp.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .text(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .text2(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .text2(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MailchimpContracts3.Lists.Members.Request.Upsert {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Location: Hashable, Sendable, JSON.Coded {
        public var latitude: MailchimpContracts3.Lists.Members.Request.Upsert.Location.Latitude?
        public var longitude: MailchimpContracts3.Lists.Members.Request.Upsert.Location.Longitude?

        public init(latitude: MailchimpContracts3.Lists.Members.Request.Upsert.Location.Latitude? = nil, longitude: MailchimpContracts3.Lists.Members.Request.Upsert.Location.Longitude? = nil) {
            self.latitude = latitude
            self.longitude = longitude
        }
    }
}

extension MailchimpContracts3.Lists.Members.Request.Upsert {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MarketingPermissions: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var marketingPermissionId: String?

        public init(enabled: Bool? = nil, marketingPermissionId: String? = nil) {
            self.enabled = enabled
            self.marketingPermissionId = marketingPermissionId
        }
    }
}

extension MailchimpContracts3.Lists.Members.Request.Upsert {
    public enum MergeFields: Hashable, Sendable, JSON.Coded {
        indirect case object(MailchimpContracts3.Lists.Members.Request.Upsert.MergeFields.Object)
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension MailchimpContracts3.Lists.Members.Request.Upsert {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case subscribed
        case unsubscribed
        case cleaned
        case pending
        case transactional
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Members.Request.Upsert {
    public enum StatusIfNew: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case subscribed
        case unsubscribed
        case cleaned
        case pending
        case transactional
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Members.Request.Upsert {
    public enum TimestampOpt: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case text2(String)
        case other(JSON)
    }
}

extension MailchimpContracts3.Lists.Members.Request.Upsert {
    public enum TimestampSignup: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case text2(String)
        case other(JSON)
    }
}

extension MailchimpContracts3.Lists.Members.Request.Update.Location.Latitude {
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

extension MailchimpContracts3.Lists.Members.Request.Update.Location.Longitude {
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

extension MailchimpContracts3.Lists.Members.Request.Update.Location {
    public enum Latitude: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension MailchimpContracts3.Lists.Members.Request.Update.Location {
    public enum Longitude: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension MailchimpContracts3.Lists.Members.Request.Update.MergeFields {
    public static var coder: Mailchimp.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Mailchimp.has(json, ["addr1", "city", "state", "zip"]) {
                    return .object(try MailchimpContracts3.Lists.Members.Request.Update.MergeFields.Object.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try MailchimpContracts3.Lists.Members.Request.Update.MergeFields.Object.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MailchimpContracts3.Lists.Members.Request.Update.MergeFields {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var addr1: String
        public var city: String
        public var state: String
        public var zip: String
        public var addr2: String?
        public var country: String?

        public init(addr1: String, city: String, state: String, zip: String, addr2: String? = nil, country: String? = nil) {
            self.addr1 = addr1
            self.city = city
            self.state = state
            self.zip = zip
            self.addr2 = addr2
            self.country = country
        }
    }
}

extension MailchimpContracts3.Lists.Members.Request.Update.Status {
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

extension MailchimpContracts3.Lists.Members.Request.Update.TimestampOpt {
    public static var coder: Mailchimp.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .text(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .text2(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .text2(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MailchimpContracts3.Lists.Members.Request.Update.TimestampSignup {
    public static var coder: Mailchimp.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .text(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .text2(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .text2(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MailchimpContracts3.Lists.Members.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Location: Hashable, Sendable, JSON.Coded {
        public var latitude: MailchimpContracts3.Lists.Members.Request.Update.Location.Latitude?
        public var longitude: MailchimpContracts3.Lists.Members.Request.Update.Location.Longitude?

        public init(latitude: MailchimpContracts3.Lists.Members.Request.Update.Location.Latitude? = nil, longitude: MailchimpContracts3.Lists.Members.Request.Update.Location.Longitude? = nil) {
            self.latitude = latitude
            self.longitude = longitude
        }
    }
}

extension MailchimpContracts3.Lists.Members.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MarketingPermissions: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var marketingPermissionId: String?

        public init(enabled: Bool? = nil, marketingPermissionId: String? = nil) {
            self.enabled = enabled
            self.marketingPermissionId = marketingPermissionId
        }
    }
}

extension MailchimpContracts3.Lists.Members.Request.Update {
    public enum MergeFields: Hashable, Sendable, JSON.Coded {
        indirect case object(MailchimpContracts3.Lists.Members.Request.Update.MergeFields.Object)
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension MailchimpContracts3.Lists.Members.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case subscribed
        case unsubscribed
        case cleaned
        case pending
        case transactional
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Members.Request.Update {
    public enum TimestampOpt: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case text2(String)
        case other(JSON)
    }
}

extension MailchimpContracts3.Lists.Members.Request.Update {
    public enum TimestampSignup: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case text2(String)
        case other(JSON)
    }
}
