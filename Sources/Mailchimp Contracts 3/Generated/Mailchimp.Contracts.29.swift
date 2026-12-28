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

extension MailchimpContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lists: Lists.Interface, Sendable {
        public protocol Interface {
            var abuseReports: MailchimpContracts3.Lists.AbuseReports { get }
            var activity: MailchimpContracts3.Lists.Activity { get }
            var clients: MailchimpContracts3.Lists.Clients { get }
            var growthHistory: MailchimpContracts3.Lists.GrowthHistory { get }
            var interestCategories: MailchimpContracts3.Lists.InterestCategories { get }
            var locations: MailchimpContracts3.Lists.Locations { get }
            var members: MailchimpContracts3.Lists.Members { get }
            var mergeFields: MailchimpContracts3.Lists.MergeFields { get }
            var segments: MailchimpContracts3.Lists.Segments { get }
            var signupForms: MailchimpContracts3.Lists.SignupForms { get }
            var surveys: MailchimpContracts3.Lists.Surveys { get }
            var tagSearch: MailchimpContracts3.Lists.TagSearch { get }
            var webhooks: MailchimpContracts3.Lists.Webhooks { get }
            func list(_ query: MailchimpContracts3.Lists.Request.ListQuery) async throws(Mailchimp.Failure) -> MailchimpContracts3.Lists.Reply.List
            func create(_ request: MailchimpContracts3.Lists.Request.Create) async throws(Mailchimp.Failure) -> Mailchimp.SubscriberList
            func get(listId: String, _ query: MailchimpContracts3.Lists.Request.GetQuery) async throws(Mailchimp.Failure) -> Mailchimp.SubscriberList
            func batchMembers(
                listId: String,
                _ query: MailchimpContracts3.Lists.Request.BatchMembersQuery,
                _ request: MailchimpContracts3.Lists.Request.BatchMembers
            ) async throws(Mailchimp.Failure) -> MailchimpContracts3.Lists.Reply.BatchMembers
            func update(listId: String, _ request: MailchimpContracts3.Lists.Request.Update) async throws(Mailchimp.Failure) -> Mailchimp.SubscriberList
            func delete(listId: String) async throws(Mailchimp.Failure)
        }
    }
}

extension MailchimpContracts3.Lists: HTTP.Interface {}

extension MailchimpContracts3.Lists.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/lists"
        HTTP.Query.form(MailchimpContracts3.Lists.Request.ListQuery.self)
    }
}

extension MailchimpContracts3.Lists.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "3.0/lists"
        HTTP.Body.json(MailchimpContracts3.Lists.Request.Create.self)
    }
}

extension MailchimpContracts3.Lists.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/lists"
        \.listId
        HTTP.Query.form(MailchimpContracts3.Lists.Request.GetQuery.self)
    }
}

extension MailchimpContracts3.Lists.BatchMembers: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "3.0/lists"
        \.listId
        HTTP.Query.form(MailchimpContracts3.Lists.Request.BatchMembersQuery.self)
        HTTP.Body.json(MailchimpContracts3.Lists.Request.BatchMembers.self)
    }
}

extension MailchimpContracts3.Lists.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "3.0/lists"
        \.listId
        HTTP.Body.json(MailchimpContracts3.Lists.Request.Update.self)
    }
}

extension MailchimpContracts3.Lists.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "3.0/lists"
        \.listId
    }
}

extension MailchimpContracts3.Lists {
    public enum Request {}
}

extension MailchimpContracts3.Lists.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: Mailchimp.Joined<String>?
        public var excludeFields: Mailchimp.Joined<String>?
        public var count: Int64?
        public var offset: Int64?
        public var beforeDateCreated: String?
        public var sinceDateCreated: String?
        public var beforeCampaignLastSent: String?
        public var sinceCampaignLastSent: String?
        public var email: String?
        public var sortField: String?
        public var sortDir: MailchimpContracts3.Lists.Request.ListQuery.SortDir?
        public var hasEcommerceStore: Bool?
        public var includeTotalContacts: Bool?

        public init(
            fields: Mailchimp.Joined<String>? = nil,
            excludeFields: Mailchimp.Joined<String>? = nil,
            count: Int64? = nil,
            offset: Int64? = nil,
            beforeDateCreated: String? = nil,
            sinceDateCreated: String? = nil,
            beforeCampaignLastSent: String? = nil,
            sinceCampaignLastSent: String? = nil,
            email: String? = nil,
            sortField: String? = nil,
            sortDir: MailchimpContracts3.Lists.Request.ListQuery.SortDir? = nil,
            hasEcommerceStore: Bool? = nil,
            includeTotalContacts: Bool? = nil
        ) {
            self.fields = fields
            self.excludeFields = excludeFields
            self.count = count
            self.offset = offset
            self.beforeDateCreated = beforeDateCreated
            self.sinceDateCreated = sinceDateCreated
            self.beforeCampaignLastSent = beforeCampaignLastSent
            self.sinceCampaignLastSent = sinceCampaignLastSent
            self.email = email
            self.sortField = sortField
            self.sortDir = sortDir
            self.hasEcommerceStore = hasEcommerceStore
            self.includeTotalContacts = includeTotalContacts
        }
    }
}

extension MailchimpContracts3.Lists.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var campaignDefaults: MailchimpContracts3.Lists.Request.Create.CampaignDefaults
        public var contact: MailchimpContracts3.Lists.Request.Create.Contact
        public var emailTypeOption: Bool
        public var name: String
        public var permissionReminder: String
        public var doubleOptin: Bool?
        public var marketingPermissions: Bool?
        public var notifyOnSubscribe: String?
        public var notifyOnUnsubscribe: String?
        public var useArchiveBar: Bool?

        public init(
            campaignDefaults: MailchimpContracts3.Lists.Request.Create.CampaignDefaults,
            contact: MailchimpContracts3.Lists.Request.Create.Contact,
            emailTypeOption: Bool,
            name: String,
            permissionReminder: String,
            doubleOptin: Bool? = nil,
            marketingPermissions: Bool? = nil,
            notifyOnSubscribe: String? = nil,
            notifyOnUnsubscribe: String? = nil,
            useArchiveBar: Bool? = nil
        ) {
            self.campaignDefaults = campaignDefaults
            self.contact = contact
            self.emailTypeOption = emailTypeOption
            self.name = name
            self.permissionReminder = permissionReminder
            self.doubleOptin = doubleOptin
            self.marketingPermissions = marketingPermissions
            self.notifyOnSubscribe = notifyOnSubscribe
            self.notifyOnUnsubscribe = notifyOnUnsubscribe
            self.useArchiveBar = useArchiveBar
        }
    }
}

extension MailchimpContracts3.Lists.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: Mailchimp.Joined<String>?
        public var excludeFields: Mailchimp.Joined<String>?
        public var includeTotalContacts: Bool?

        public init(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil, includeTotalContacts: Bool? = nil) {
            self.fields = fields
            self.excludeFields = excludeFields
            self.includeTotalContacts = includeTotalContacts
        }
    }
}

extension MailchimpContracts3.Lists.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct BatchMembersQuery: Hashable, Sendable, Form.Coded {
        public var skipMergeValidation: Bool?
        public var skipDuplicateCheck: Bool?

        public init(skipMergeValidation: Bool? = nil, skipDuplicateCheck: Bool? = nil) {
            self.skipMergeValidation = skipMergeValidation
            self.skipDuplicateCheck = skipDuplicateCheck
        }
    }
}

extension MailchimpContracts3.Lists.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchMembers: Hashable, Sendable, JSON.Coded {
        public var members: [MailchimpContracts3.Lists.Request.BatchMembers.Members]
        public var syncTags: Bool?
        public var updateExisting: Bool?

        public init(members: [MailchimpContracts3.Lists.Request.BatchMembers.Members], syncTags: Bool? = nil, updateExisting: Bool? = nil) {
            self.members = members
            self.syncTags = syncTags
            self.updateExisting = updateExisting
        }
    }
}

extension MailchimpContracts3.Lists.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var campaignDefaults: MailchimpContracts3.Lists.Request.Update.CampaignDefaults?
        public var contact: MailchimpContracts3.Lists.Request.Update.Contact?
        public var doubleOptin: Bool?
        public var emailTypeOption: Bool?
        public var marketingPermissions: Bool?
        public var name: String?
        public var notifyOnSubscribe: String?
        public var notifyOnUnsubscribe: String?
        public var permissionReminder: String?
        public var useArchiveBar: Bool?

        public init(
            campaignDefaults: MailchimpContracts3.Lists.Request.Update.CampaignDefaults? = nil,
            contact: MailchimpContracts3.Lists.Request.Update.Contact? = nil,
            doubleOptin: Bool? = nil,
            emailTypeOption: Bool? = nil,
            marketingPermissions: Bool? = nil,
            name: String? = nil,
            notifyOnSubscribe: String? = nil,
            notifyOnUnsubscribe: String? = nil,
            permissionReminder: String? = nil,
            useArchiveBar: Bool? = nil
        ) {
            self.campaignDefaults = campaignDefaults
            self.contact = contact
            self.doubleOptin = doubleOptin
            self.emailTypeOption = emailTypeOption
            self.marketingPermissions = marketingPermissions
            self.name = name
            self.notifyOnSubscribe = notifyOnSubscribe
            self.notifyOnUnsubscribe = notifyOnUnsubscribe
            self.permissionReminder = permissionReminder
            self.useArchiveBar = useArchiveBar
        }
    }
}

extension MailchimpContracts3.Lists {
    public enum Reply {}
}

extension MailchimpContracts3.Lists.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var lists: [Mailchimp.SubscriberList]
        @Named("_links")
        public var links: [MailchimpContracts3.Lists.Reply.List.Links]?
        public var constraints: MailchimpContracts3.Lists.Reply.List.Constraints?
        public var totalItems: Int64?

        public init(
            lists: [Mailchimp.SubscriberList],
            links: [MailchimpContracts3.Lists.Reply.List.Links]? = nil,
            constraints: MailchimpContracts3.Lists.Reply.List.Constraints? = nil,
            totalItems: Int64? = nil
        ) {
            self.lists = lists
            self.links = links
            self.constraints = constraints
            self.totalItems = totalItems
        }
    }
}

extension MailchimpContracts3.Lists.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchMembers: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts3.Lists.Reply.BatchMembers.Links]?
        public var errorCount: Int64?
        public var errors: [MailchimpContracts3.Lists.Reply.BatchMembers.Errors]?
        public var newMembers: [Mailchimp.ListsPost]?
        public var totalCreated: Int64?
        public var totalUpdated: Int64?
        public var updatedMembers: [Mailchimp.ListsPost]?

        public init(
            links: [MailchimpContracts3.Lists.Reply.BatchMembers.Links]? = nil,
            errorCount: Int64? = nil,
            errors: [MailchimpContracts3.Lists.Reply.BatchMembers.Errors]? = nil,
            newMembers: [Mailchimp.ListsPost]? = nil,
            totalCreated: Int64? = nil,
            totalUpdated: Int64? = nil,
            updatedMembers: [Mailchimp.ListsPost]? = nil
        ) {
            self.links = links
            self.errorCount = errorCount
            self.errors = errors
            self.newMembers = newMembers
            self.totalCreated = totalCreated
            self.totalUpdated = totalUpdated
            self.updatedMembers = updatedMembers
        }
    }
}

extension MailchimpContracts3.Lists.Request.ListQuery.SortDir {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Request.ListQuery {
    public enum SortDir: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case desc = "DESC"
    }
}

extension MailchimpContracts3.Lists.Reply.List.Links.Method {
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

extension MailchimpContracts3.Lists.Reply.List.Links {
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

extension MailchimpContracts3.Lists.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts3.Lists.Reply.List.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts3.Lists.Reply.List.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension MailchimpContracts3.Lists.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Constraints: Hashable, Sendable, JSON.Coded {
        public var maxInstances: Int64
        public var mayCreate: Bool
        public var currentTotalInstances: Int64?

        public init(maxInstances: Int64, mayCreate: Bool, currentTotalInstances: Int64? = nil) {
            self.maxInstances = maxInstances
            self.mayCreate = mayCreate
            self.currentTotalInstances = currentTotalInstances
        }
    }
}

extension MailchimpContracts3.Lists.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CampaignDefaults: Hashable, Sendable, JSON.Coded {
        public var fromEmail: String
        public var fromName: String
        public var language: String
        public var subject: String

        public init(fromEmail: String, fromName: String, language: String, subject: String) {
            self.fromEmail = fromEmail
            self.fromName = fromName
            self.language = language
            self.subject = subject
        }
    }
}

extension MailchimpContracts3.Lists.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Contact: Hashable, Sendable, JSON.Coded {
        public var address1: String
        public var city: String
        public var company: String
        public var country: String
        public var address2: String?
        public var phone: String?
        public var state: String?
        public var zip: String?

        public init(address1: String, city: String, company: String, country: String, address2: String? = nil, phone: String? = nil, state: String? = nil, zip: String? = nil) {
            self.address1 = address1
            self.city = city
            self.company = company
            self.country = country
            self.address2 = address2
            self.phone = phone
            self.state = state
            self.zip = zip
        }
    }
}

extension MailchimpContracts3.Lists.Request.BatchMembers.Members.Location.Latitude {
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

extension MailchimpContracts3.Lists.Request.BatchMembers.Members.Location.Longitude {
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

extension MailchimpContracts3.Lists.Request.BatchMembers.Members.Location {
    public enum Latitude: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension MailchimpContracts3.Lists.Request.BatchMembers.Members.Location {
    public enum Longitude: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension MailchimpContracts3.Lists.Request.BatchMembers.Members.Status {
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

extension MailchimpContracts3.Lists.Request.BatchMembers.Members.StatusIfNew {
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

extension MailchimpContracts3.Lists.Request.BatchMembers.Members.TimestampOpt {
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

extension MailchimpContracts3.Lists.Request.BatchMembers.Members.TimestampSignup {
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

extension MailchimpContracts3.Lists.Request.BatchMembers.Members {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Location: Hashable, Sendable, JSON.Coded {
        public var latitude: MailchimpContracts3.Lists.Request.BatchMembers.Members.Location.Latitude?
        public var longitude: MailchimpContracts3.Lists.Request.BatchMembers.Members.Location.Longitude?

        public init(
            latitude: MailchimpContracts3.Lists.Request.BatchMembers.Members.Location.Latitude? = nil,
            longitude: MailchimpContracts3.Lists.Request.BatchMembers.Members.Location.Longitude? = nil
        ) {
            self.latitude = latitude
            self.longitude = longitude
        }
    }
}

extension MailchimpContracts3.Lists.Request.BatchMembers.Members {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case subscribed
        case unsubscribed
        case cleaned
        case pending
        case transactional
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Request.BatchMembers.Members {
    public enum StatusIfNew: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case subscribed
        case unsubscribed
        case cleaned
        case pending
        case transactional
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Request.BatchMembers.Members {
    public enum TimestampOpt: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case text2(String)
        case other(JSON)
    }
}

extension MailchimpContracts3.Lists.Request.BatchMembers.Members {
    public enum TimestampSignup: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case text2(String)
        case other(JSON)
    }
}

extension MailchimpContracts3.Lists.Request.BatchMembers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Members: Hashable, Sendable, JSON.Coded {
        public var emailAddress: String?
        public var emailType: String?
        public var interests: JSON?
        public var ipOpt: String?
        public var ipSignup: String?
        public var language: String?
        public var location: MailchimpContracts3.Lists.Request.BatchMembers.Members.Location?
        public var mergeFields: JSON?
        public var tags: [JSON]?
        public var status: MailchimpContracts3.Lists.Request.BatchMembers.Members.Status?
        public var statusIfNew: MailchimpContracts3.Lists.Request.BatchMembers.Members.StatusIfNew?
        public var timestampOpt: MailchimpContracts3.Lists.Request.BatchMembers.Members.TimestampOpt?
        public var timestampSignup: MailchimpContracts3.Lists.Request.BatchMembers.Members.TimestampSignup?
        public var vip: Bool?

        public init(
            emailAddress: String? = nil,
            emailType: String? = nil,
            interests: JSON? = nil,
            ipOpt: String? = nil,
            ipSignup: String? = nil,
            language: String? = nil,
            location: MailchimpContracts3.Lists.Request.BatchMembers.Members.Location? = nil,
            mergeFields: JSON? = nil,
            tags: [JSON]? = nil,
            status: MailchimpContracts3.Lists.Request.BatchMembers.Members.Status? = nil,
            statusIfNew: MailchimpContracts3.Lists.Request.BatchMembers.Members.StatusIfNew? = nil,
            timestampOpt: MailchimpContracts3.Lists.Request.BatchMembers.Members.TimestampOpt? = nil,
            timestampSignup: MailchimpContracts3.Lists.Request.BatchMembers.Members.TimestampSignup? = nil,
            vip: Bool? = nil
        ) {
            self.emailAddress = emailAddress
            self.emailType = emailType
            self.interests = interests
            self.ipOpt = ipOpt
            self.ipSignup = ipSignup
            self.language = language
            self.location = location
            self.mergeFields = mergeFields
            self.tags = tags
            self.status = status
            self.statusIfNew = statusIfNew
            self.timestampOpt = timestampOpt
            self.timestampSignup = timestampSignup
            self.vip = vip
        }
    }
}

extension MailchimpContracts3.Lists.Reply.BatchMembers.Links.Method {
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

extension MailchimpContracts3.Lists.Reply.BatchMembers.Links {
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

extension MailchimpContracts3.Lists.Reply.BatchMembers.Errors.ErrorCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ERROR_CONTACT_EXISTS": .errorContactExists
            case "ERROR_GENERIC": .errorGeneric
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .errorContactExists: "ERROR_CONTACT_EXISTS"
        case .errorGeneric: "ERROR_GENERIC"
        case .other(let value): value
        }
    }
}

extension MailchimpContracts3.Lists.Reply.BatchMembers.Errors {
    public enum ErrorCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case errorContactExists
        case errorGeneric
        case other(String)
    }
}

extension MailchimpContracts3.Lists.Reply.BatchMembers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts3.Lists.Reply.BatchMembers.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts3.Lists.Reply.BatchMembers.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension MailchimpContracts3.Lists.Reply.BatchMembers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var emailAddress: String?
        public var error: String?
        public var errorCode: MailchimpContracts3.Lists.Reply.BatchMembers.Errors.ErrorCode?
        public var field: String?
        public var fieldMessage: String?

        public init(
            emailAddress: String? = nil,
            error: String? = nil,
            errorCode: MailchimpContracts3.Lists.Reply.BatchMembers.Errors.ErrorCode? = nil,
            field: String? = nil,
            fieldMessage: String? = nil
        ) {
            self.emailAddress = emailAddress
            self.error = error
            self.errorCode = errorCode
            self.field = field
            self.fieldMessage = fieldMessage
        }
    }
}

extension MailchimpContracts3.Lists.Request.Update {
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

extension MailchimpContracts3.Lists.Request.Update {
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
