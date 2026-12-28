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

extension MailchimpContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AccountExports: AccountExports.Interface, Sendable {
        public protocol Interface {
            func list(_ query: MailchimpContracts1.AccountExports.Request.ListQuery) async throws(Mailchimp.Failure) -> MailchimpContracts1.AccountExports.Reply.List
            func create(_ request: MailchimpContracts1.AccountExports.Request.Create) async throws(Mailchimp.Failure) -> MailchimpContracts1.AccountExports.Reply.Create
            func get(exportId: String, _ query: MailchimpContracts1.AccountExports.Request.GetQuery) async throws(Mailchimp.Failure) -> MailchimpContracts1.AccountExports.Reply.Get
        }
    }
}

extension MailchimpContracts1.AccountExports: HTTP.Interface {}

extension MailchimpContracts1.AccountExports.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/account-exports"
        HTTP.Query.form(MailchimpContracts1.AccountExports.Request.ListQuery.self)
    }
}

extension MailchimpContracts1.AccountExports.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "3.0/account-exports"
        HTTP.Body.json(MailchimpContracts1.AccountExports.Request.Create.self)
    }
}

extension MailchimpContracts1.AccountExports.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/account-exports"
        \.exportId
        HTTP.Query.form(MailchimpContracts1.AccountExports.Request.GetQuery.self)
    }
}

extension MailchimpContracts1.AccountExports {
    public enum Request {}
}

extension MailchimpContracts1.AccountExports.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: Mailchimp.Joined<String>?
        public var excludeFields: Mailchimp.Joined<String>?
        public var count: Int64?
        public var offset: Int64?

        public init(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil, count: Int64? = nil, offset: Int64? = nil) {
            self.fields = fields
            self.excludeFields = excludeFields
            self.count = count
            self.offset = offset
        }
    }
}

extension MailchimpContracts1.AccountExports.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var includeStages: [MailchimpContracts1.AccountExports.Request.Create.IncludeStages]
        public var sinceTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(includeStages: [MailchimpContracts1.AccountExports.Request.Create.IncludeStages], sinceTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.includeStages = includeStages
            self.sinceTimestamp = sinceTimestamp
        }
    }
}

extension MailchimpContracts1.AccountExports.Request {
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

extension MailchimpContracts1.AccountExports {
    public enum Reply {}
}

extension MailchimpContracts1.AccountExports.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts1.AccountExports.Reply.List.Links]?
        public var exports: [MailchimpContracts1.AccountExports.Reply.List.Exports]?
        public var totalItems: Int64?

        public init(links: [MailchimpContracts1.AccountExports.Reply.List.Links]? = nil, exports: [MailchimpContracts1.AccountExports.Reply.List.Exports]? = nil, totalItems: Int64? = nil) {
            self.links = links
            self.exports = exports
            self.totalItems = totalItems
        }
    }
}

extension MailchimpContracts1.AccountExports.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts1.AccountExports.Reply.Create.Links]?
        public var downloadUrl: String?
        public var exportId: Int64?
        public var finished: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sizeInBytes: Int64?
        public var started: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            links: [MailchimpContracts1.AccountExports.Reply.Create.Links]? = nil,
            downloadUrl: String? = nil,
            exportId: Int64? = nil,
            finished: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sizeInBytes: Int64? = nil,
            started: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.links = links
            self.downloadUrl = downloadUrl
            self.exportId = exportId
            self.finished = finished
            self.sizeInBytes = sizeInBytes
            self.started = started
        }
    }
}

extension MailchimpContracts1.AccountExports.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts1.AccountExports.Reply.Get.Links]?
        public var downloadUrl: String?
        public var exportId: Int64?
        public var finished: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sizeInBytes: Int64?
        public var started: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            links: [MailchimpContracts1.AccountExports.Reply.Get.Links]? = nil,
            downloadUrl: String? = nil,
            exportId: Int64? = nil,
            finished: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sizeInBytes: Int64? = nil,
            started: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.links = links
            self.downloadUrl = downloadUrl
            self.exportId = exportId
            self.finished = finished
            self.sizeInBytes = sizeInBytes
            self.started = started
        }
    }
}

extension MailchimpContracts1.AccountExports.Reply.List.Links.Method {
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

extension MailchimpContracts1.AccountExports.Reply.List.Links {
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

extension MailchimpContracts1.AccountExports.Reply.List.Exports.Links.Method {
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

extension MailchimpContracts1.AccountExports.Reply.List.Exports.Links {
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

extension MailchimpContracts1.AccountExports.Reply.List.Exports {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts1.AccountExports.Reply.List.Exports.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts1.AccountExports.Reply.List.Exports.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension MailchimpContracts1.AccountExports.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts1.AccountExports.Reply.List.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts1.AccountExports.Reply.List.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension MailchimpContracts1.AccountExports.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Exports: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts1.AccountExports.Reply.List.Exports.Links]?
        public var downloadUrl: String?
        public var exportId: Int64?
        public var finished: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sizeInBytes: Int64?
        public var started: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            links: [MailchimpContracts1.AccountExports.Reply.List.Exports.Links]? = nil,
            downloadUrl: String? = nil,
            exportId: Int64? = nil,
            finished: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sizeInBytes: Int64? = nil,
            started: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.links = links
            self.downloadUrl = downloadUrl
            self.exportId = exportId
            self.finished = finished
            self.sizeInBytes = sizeInBytes
            self.started = started
        }
    }
}

extension MailchimpContracts1.AccountExports.Request.Create.IncludeStages {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "audiences": .audiences
            case "campaigns": .campaigns
            case "events": .events
            case "gallery_files": .galleryFiles
            case "reports": .reports
            case "templates": .templates
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .audiences: "audiences"
        case .campaigns: "campaigns"
        case .events: "events"
        case .galleryFiles: "gallery_files"
        case .reports: "reports"
        case .templates: "templates"
        case .other(let value): value
        }
    }
}

extension MailchimpContracts1.AccountExports.Request.Create {
    public enum IncludeStages: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case audiences
        case campaigns
        case events
        case galleryFiles
        case reports
        case templates
        case other(String)
    }
}

extension MailchimpContracts1.AccountExports.Reply.Create.Links.Method {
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

extension MailchimpContracts1.AccountExports.Reply.Create.Links {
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

extension MailchimpContracts1.AccountExports.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts1.AccountExports.Reply.Create.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts1.AccountExports.Reply.Create.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension MailchimpContracts1.AccountExports.Reply.Get.Links.Method {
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

extension MailchimpContracts1.AccountExports.Reply.Get.Links {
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

extension MailchimpContracts1.AccountExports.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts1.AccountExports.Reply.Get.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts1.AccountExports.Reply.Get.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}
