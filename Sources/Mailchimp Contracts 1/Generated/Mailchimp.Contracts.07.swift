public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_1

extension MailchimpContracts1.Audiences {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Contacts: Contacts.Interface, Sendable {
        public protocol Interface {
            var actions: MailchimpContracts1.Audiences.Contacts.Actions { get }
            func list(audienceId: String, _ query: MailchimpContracts1.Audiences.Contacts.Request.ListQuery) async throws(Mailchimp.Failure) -> MailchimpContracts1.Audiences.Contacts.Reply.List
            func create(
                audienceId: String,
                _ query: MailchimpContracts1.Audiences.Contacts.Request.CreateQuery,
                _ request: MailchimpContracts1.Audiences.Contacts.Request.Create
            ) async throws(Mailchimp.Failure) -> Mailchimp.AudiencesContact
            func get(audienceId: String, contactId: String, _ query: MailchimpContracts1.Audiences.Contacts.Request.GetQuery) async throws(Mailchimp.Failure) -> Mailchimp.AudiencesContact
            func update(
                audienceId: String,
                contactId: String,
                _ query: MailchimpContracts1.Audiences.Contacts.Request.UpdateQuery,
                _ request: MailchimpContracts1.Audiences.Contacts.Request.Update
            ) async throws(Mailchimp.Failure) -> Mailchimp.AudiencesContact
            func delete(audienceId: String, contactId: String) async throws(Mailchimp.Failure)
        }
    }
}

extension MailchimpContracts1.Audiences.Contacts: HTTP.Interface {}

extension MailchimpContracts1.Audiences.Contacts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/audiences"
        \.audienceId
        "contacts"
        HTTP.Query.form(MailchimpContracts1.Audiences.Contacts.Request.ListQuery.self)
    }
}

extension MailchimpContracts1.Audiences.Contacts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "3.0/audiences"
        \.audienceId
        "contacts"
        HTTP.Query.form(MailchimpContracts1.Audiences.Contacts.Request.CreateQuery.self)
        HTTP.Body.json(MailchimpContracts1.Audiences.Contacts.Request.Create.self)
    }
}

extension MailchimpContracts1.Audiences.Contacts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/audiences"
        \.audienceId
        "contacts"
        \.contactId
        HTTP.Query.form(MailchimpContracts1.Audiences.Contacts.Request.GetQuery.self)
    }
}

extension MailchimpContracts1.Audiences.Contacts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "3.0/audiences"
        \.audienceId
        "contacts"
        \.contactId
        HTTP.Query.form(MailchimpContracts1.Audiences.Contacts.Request.UpdateQuery.self)
        HTTP.Body.json(MailchimpContracts1.Audiences.Contacts.Request.Update.self)
    }
}

extension MailchimpContracts1.Audiences.Contacts.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "3.0/audiences"
        \.audienceId
        "contacts"
        \.contactId
    }
}

extension MailchimpContracts1.Audiences.Contacts {
    public enum Request {}
}

extension MailchimpContracts1.Audiences.Contacts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: Mailchimp.Joined<String>?
        public var excludeFields: Mailchimp.Joined<String>?
        public var count: Int64?
        public var cursor: String?
        public var createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sortField: MailchimpContracts1.Audiences.Contacts.Request.ListQuery.SortField?
        public var sortDir: MailchimpContracts1.Audiences.Contacts.Request.ListQuery.SortDir?

        public init(
            fields: Mailchimp.Joined<String>? = nil,
            excludeFields: Mailchimp.Joined<String>? = nil,
            count: Int64? = nil,
            cursor: String? = nil,
            createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sortField: MailchimpContracts1.Audiences.Contacts.Request.ListQuery.SortField? = nil,
            sortDir: MailchimpContracts1.Audiences.Contacts.Request.ListQuery.SortDir? = nil
        ) {
            self.fields = fields
            self.excludeFields = excludeFields
            self.count = count
            self.cursor = cursor
            self.createdBefore = createdBefore
            self.createdSince = createdSince
            self.updatedBefore = updatedBefore
            self.updatedSince = updatedSince
            self.sortField = sortField
            self.sortDir = sortDir
        }
    }
}

extension MailchimpContracts1.Audiences.Contacts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var mergeFieldValidationMode: MailchimpContracts1.Audiences.Contacts.Request.CreateQuery.MergeFieldValidationMode?
        public var dataMode: MailchimpContracts1.Audiences.Contacts.Request.CreateQuery.DataMode?

        public init(
            mergeFieldValidationMode: MailchimpContracts1.Audiences.Contacts.Request.CreateQuery.MergeFieldValidationMode? = nil,
            dataMode: MailchimpContracts1.Audiences.Contacts.Request.CreateQuery.DataMode? = nil
        ) {
            self.mergeFieldValidationMode = mergeFieldValidationMode
            self.dataMode = dataMode
        }
    }
}

extension MailchimpContracts1.Audiences.Contacts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var emailChannel: MailchimpContracts1.Audiences.Contacts.Request.Create.EmailChannel?
        public var language: String?
        public var mergeFields: JSON?
        public var smsChannel: MailchimpContracts1.Audiences.Contacts.Request.Create.SmsChannel?
        public var tags: [MailchimpContracts1.Audiences.Contacts.Request.Create.Tags]?
        public var updateExisting: Bool?

        public init(
            emailChannel: MailchimpContracts1.Audiences.Contacts.Request.Create.EmailChannel? = nil,
            language: String? = nil,
            mergeFields: JSON? = nil,
            smsChannel: MailchimpContracts1.Audiences.Contacts.Request.Create.SmsChannel? = nil,
            tags: [MailchimpContracts1.Audiences.Contacts.Request.Create.Tags]? = nil,
            updateExisting: Bool? = nil
        ) {
            self.emailChannel = emailChannel
            self.language = language
            self.mergeFields = mergeFields
            self.smsChannel = smsChannel
            self.tags = tags
            self.updateExisting = updateExisting
        }
    }
}

extension MailchimpContracts1.Audiences.Contacts.Request {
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

extension MailchimpContracts1.Audiences.Contacts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var mergeFieldValidationMode: MailchimpContracts1.Audiences.Contacts.Request.UpdateQuery.MergeFieldValidationMode?
        public var dataMode: MailchimpContracts1.Audiences.Contacts.Request.UpdateQuery.DataMode?

        public init(
            mergeFieldValidationMode: MailchimpContracts1.Audiences.Contacts.Request.UpdateQuery.MergeFieldValidationMode? = nil,
            dataMode: MailchimpContracts1.Audiences.Contacts.Request.UpdateQuery.DataMode? = nil
        ) {
            self.mergeFieldValidationMode = mergeFieldValidationMode
            self.dataMode = dataMode
        }
    }
}

extension MailchimpContracts1.Audiences.Contacts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var emailChannel: MailchimpContracts1.Audiences.Contacts.Request.Update.EmailChannel?
        public var language: String?
        public var mergeFields: JSON?
        public var smsChannel: MailchimpContracts1.Audiences.Contacts.Request.Update.SmsChannel?
        public var tags: [MailchimpContracts1.Audiences.Contacts.Request.Update.Tags]?

        public init(
            emailChannel: MailchimpContracts1.Audiences.Contacts.Request.Update.EmailChannel? = nil,
            language: String? = nil,
            mergeFields: JSON? = nil,
            smsChannel: MailchimpContracts1.Audiences.Contacts.Request.Update.SmsChannel? = nil,
            tags: [MailchimpContracts1.Audiences.Contacts.Request.Update.Tags]? = nil
        ) {
            self.emailChannel = emailChannel
            self.language = language
            self.mergeFields = mergeFields
            self.smsChannel = smsChannel
            self.tags = tags
        }
    }
}

extension MailchimpContracts1.Audiences.Contacts {
    public enum Reply {}
}

extension MailchimpContracts1.Audiences.Contacts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var contacts: [Mailchimp.AudiencesContact]?
        public var nextCursor: String?
        @Named("_links")
        public var links: [MailchimpContracts1.Audiences.Contacts.Reply.List.Links]?

        public init(contacts: [Mailchimp.AudiencesContact]? = nil, nextCursor: String? = nil, links: [MailchimpContracts1.Audiences.Contacts.Reply.List.Links]? = nil) {
            self.contacts = contacts
            self.nextCursor = nextCursor
            self.links = links
        }
    }
}

extension MailchimpContracts1.Audiences.Contacts.Request.ListQuery.SortField {
    public var description: String { rawValue }
}

extension MailchimpContracts1.Audiences.Contacts.Request.ListQuery.SortDir {
    public var description: String { rawValue }
}

extension MailchimpContracts1.Audiences.Contacts.Request.ListQuery {
    public enum SortField: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }
}

extension MailchimpContracts1.Audiences.Contacts.Request.ListQuery {
    public enum SortDir: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case desc = "DESC"
    }
}

extension MailchimpContracts1.Audiences.Contacts.Reply.List.Links.Method {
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

extension MailchimpContracts1.Audiences.Contacts.Reply.List.Links {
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

extension MailchimpContracts1.Audiences.Contacts.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts1.Audiences.Contacts.Reply.List.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts1.Audiences.Contacts.Reply.List.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension MailchimpContracts1.Audiences.Contacts.Request.CreateQuery.MergeFieldValidationMode {
    public var description: String { rawValue }
}

extension MailchimpContracts1.Audiences.Contacts.Request.CreateQuery.DataMode {
    public var description: String { rawValue }
}

extension MailchimpContracts1.Audiences.Contacts.Request.CreateQuery {
    public enum MergeFieldValidationMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ignoreRequiredChecks = "ignore_required_checks"
        case strict
    }
}

extension MailchimpContracts1.Audiences.Contacts.Request.CreateQuery {
    public enum DataMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case historical
        case live
    }
}

extension MailchimpContracts1.Audiences.Contacts.Request.Create.EmailChannel.MarketingConsent.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "confirmed": .confirmed
            case "consented": .consented
            case "denied": .denied
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .confirmed: "confirmed"
        case .consented: "consented"
        case .denied: "denied"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension MailchimpContracts1.Audiences.Contacts.Request.Create.EmailChannel.MarketingConsent {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case confirmed
        case consented
        case denied
        case unknown
        case other(String)
    }
}

extension MailchimpContracts1.Audiences.Contacts.Request.Create.EmailChannel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MarketingConsent: Hashable, Sendable, JSON.Coded {
        public var status: MailchimpContracts1.Audiences.Contacts.Request.Create.EmailChannel.MarketingConsent.Status?

        public init(status: MailchimpContracts1.Audiences.Contacts.Request.Create.EmailChannel.MarketingConsent.Status? = nil) {
            self.status = status
        }
    }
}

extension MailchimpContracts1.Audiences.Contacts.Request.Create.SmsChannel.MarketingConsent.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "consented": .consented
            case "confirmed": .confirmed
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .consented: "consented"
        case .confirmed: "confirmed"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension MailchimpContracts1.Audiences.Contacts.Request.Create.SmsChannel.MarketingConsent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Source: Hashable, Sendable, JSON.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}

extension MailchimpContracts1.Audiences.Contacts.Request.Create.SmsChannel.MarketingConsent {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case consented
        case confirmed
        case unknown
        case other(String)
    }
}

extension MailchimpContracts1.Audiences.Contacts.Request.Create.SmsChannel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MarketingConsent: Hashable, Sendable, JSON.Coded {
        public var source: MailchimpContracts1.Audiences.Contacts.Request.Create.SmsChannel.MarketingConsent.Source?
        public var status: MailchimpContracts1.Audiences.Contacts.Request.Create.SmsChannel.MarketingConsent.Status?
        public var capturedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            source: MailchimpContracts1.Audiences.Contacts.Request.Create.SmsChannel.MarketingConsent.Source? = nil,
            status: MailchimpContracts1.Audiences.Contacts.Request.Create.SmsChannel.MarketingConsent.Status? = nil,
            capturedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.source = source
            self.status = status
            self.capturedAt = capturedAt
        }
    }
}

extension MailchimpContracts1.Audiences.Contacts.Request.Create.Tags.TagObject.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .other(let value): value
        }
    }
}

extension MailchimpContracts1.Audiences.Contacts.Request.Create.Tags.TagObject {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension MailchimpContracts1.Audiences.Contacts.Request.Create.Tags {
    public static var coder: Mailchimp.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Mailchimp.has(json, ["name", "status"]) { return .tagObject(try MailchimpContracts1.Audiences.Contacts.Request.Create.Tags.TagObject.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .tagObject(let value): try MailchimpContracts1.Audiences.Contacts.Request.Create.Tags.TagObject.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MailchimpContracts1.Audiences.Contacts.Request.Create.Tags {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TagObject: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var status: MailchimpContracts1.Audiences.Contacts.Request.Create.Tags.TagObject.Status

        public init(name: String, status: MailchimpContracts1.Audiences.Contacts.Request.Create.Tags.TagObject.Status) {
            self.name = name
            self.status = status
        }
    }
}

extension MailchimpContracts1.Audiences.Contacts.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailChannel: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var marketingConsent: MailchimpContracts1.Audiences.Contacts.Request.Create.EmailChannel.MarketingConsent?

        public init(email: String? = nil, marketingConsent: MailchimpContracts1.Audiences.Contacts.Request.Create.EmailChannel.MarketingConsent? = nil) {
            self.email = email
            self.marketingConsent = marketingConsent
        }
    }
}

extension MailchimpContracts1.Audiences.Contacts.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SmsChannel: Hashable, Sendable, JSON.Coded {
        public var marketingConsent: MailchimpContracts1.Audiences.Contacts.Request.Create.SmsChannel.MarketingConsent?
        public var smsPhone: String?

        public init(marketingConsent: MailchimpContracts1.Audiences.Contacts.Request.Create.SmsChannel.MarketingConsent? = nil, smsPhone: String? = nil) {
            self.marketingConsent = marketingConsent
            self.smsPhone = smsPhone
        }
    }
}

extension MailchimpContracts1.Audiences.Contacts.Request.Create {
    public enum Tags: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case tagObject(MailchimpContracts1.Audiences.Contacts.Request.Create.Tags.TagObject)
        case other(JSON)
    }
}

extension MailchimpContracts1.Audiences.Contacts.Request.UpdateQuery.MergeFieldValidationMode {
    public var description: String { rawValue }
}

extension MailchimpContracts1.Audiences.Contacts.Request.UpdateQuery.DataMode {
    public var description: String { rawValue }
}

extension MailchimpContracts1.Audiences.Contacts.Request.UpdateQuery {
    public enum MergeFieldValidationMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ignoreRequiredChecks = "ignore_required_checks"
        case strict
    }
}

extension MailchimpContracts1.Audiences.Contacts.Request.UpdateQuery {
    public enum DataMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case historical
        case live
    }
}

extension MailchimpContracts1.Audiences.Contacts.Request.Update.EmailChannel.MarketingConsent.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "consented": .consented
            case "denied": .denied
            case "confirmed": .confirmed
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .consented: "consented"
        case .denied: "denied"
        case .confirmed: "confirmed"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension MailchimpContracts1.Audiences.Contacts.Request.Update.EmailChannel.MarketingConsent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Source: Hashable, Sendable, JSON.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}

extension MailchimpContracts1.Audiences.Contacts.Request.Update.EmailChannel.MarketingConsent {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case consented
        case denied
        case confirmed
        case unknown
        case other(String)
    }
}

extension MailchimpContracts1.Audiences.Contacts.Request.Update.EmailChannel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MarketingConsent: Hashable, Sendable, JSON.Coded {
        public var source: MailchimpContracts1.Audiences.Contacts.Request.Update.EmailChannel.MarketingConsent.Source?
        public var status: MailchimpContracts1.Audiences.Contacts.Request.Update.EmailChannel.MarketingConsent.Status?
        public var capturedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            source: MailchimpContracts1.Audiences.Contacts.Request.Update.EmailChannel.MarketingConsent.Source? = nil,
            status: MailchimpContracts1.Audiences.Contacts.Request.Update.EmailChannel.MarketingConsent.Status? = nil,
            capturedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.source = source
            self.status = status
            self.capturedAt = capturedAt
        }
    }
}

extension MailchimpContracts1.Audiences.Contacts.Request.Update.SmsChannel.MarketingConsent.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "consented": .consented
            case "confirmed": .confirmed
            case "denied": .denied
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .consented: "consented"
        case .confirmed: "confirmed"
        case .denied: "denied"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension MailchimpContracts1.Audiences.Contacts.Request.Update.SmsChannel.MarketingConsent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Source: Hashable, Sendable, JSON.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}

extension MailchimpContracts1.Audiences.Contacts.Request.Update.SmsChannel.MarketingConsent {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case consented
        case confirmed
        case denied
        case unknown
        case other(String)
    }
}

extension MailchimpContracts1.Audiences.Contacts.Request.Update.SmsChannel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MarketingConsent: Hashable, Sendable, JSON.Coded {
        public var source: MailchimpContracts1.Audiences.Contacts.Request.Update.SmsChannel.MarketingConsent.Source?
        public var status: MailchimpContracts1.Audiences.Contacts.Request.Update.SmsChannel.MarketingConsent.Status?
        public var capturedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            source: MailchimpContracts1.Audiences.Contacts.Request.Update.SmsChannel.MarketingConsent.Source? = nil,
            status: MailchimpContracts1.Audiences.Contacts.Request.Update.SmsChannel.MarketingConsent.Status? = nil,
            capturedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.source = source
            self.status = status
            self.capturedAt = capturedAt
        }
    }
}

extension MailchimpContracts1.Audiences.Contacts.Request.Update.Tags.TagObject.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .other(let value): value
        }
    }
}

extension MailchimpContracts1.Audiences.Contacts.Request.Update.Tags.TagObject {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension MailchimpContracts1.Audiences.Contacts.Request.Update.Tags {
    public static var coder: Mailchimp.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Mailchimp.has(json, ["name", "status"]) { return .tagObject(try MailchimpContracts1.Audiences.Contacts.Request.Update.Tags.TagObject.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .tagObject(let value): try MailchimpContracts1.Audiences.Contacts.Request.Update.Tags.TagObject.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MailchimpContracts1.Audiences.Contacts.Request.Update.Tags {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TagObject: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var status: MailchimpContracts1.Audiences.Contacts.Request.Update.Tags.TagObject.Status

        public init(name: String, status: MailchimpContracts1.Audiences.Contacts.Request.Update.Tags.TagObject.Status) {
            self.name = name
            self.status = status
        }
    }
}

extension MailchimpContracts1.Audiences.Contacts.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailChannel: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var marketingConsent: MailchimpContracts1.Audiences.Contacts.Request.Update.EmailChannel.MarketingConsent?

        public init(email: String? = nil, marketingConsent: MailchimpContracts1.Audiences.Contacts.Request.Update.EmailChannel.MarketingConsent? = nil) {
            self.email = email
            self.marketingConsent = marketingConsent
        }
    }
}

extension MailchimpContracts1.Audiences.Contacts.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SmsChannel: Hashable, Sendable, JSON.Coded {
        public var marketingConsent: MailchimpContracts1.Audiences.Contacts.Request.Update.SmsChannel.MarketingConsent?
        public var smsPhone: String?

        public init(marketingConsent: MailchimpContracts1.Audiences.Contacts.Request.Update.SmsChannel.MarketingConsent? = nil, smsPhone: String? = nil) {
            self.marketingConsent = marketingConsent
            self.smsPhone = smsPhone
        }
    }
}

extension MailchimpContracts1.Audiences.Contacts.Request.Update {
    public enum Tags: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case tagObject(MailchimpContracts1.Audiences.Contacts.Request.Update.Tags.TagObject)
        case other(JSON)
    }
}
