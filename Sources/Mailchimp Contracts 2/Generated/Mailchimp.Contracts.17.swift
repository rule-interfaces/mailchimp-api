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

extension MailchimpContracts2.FileManager {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Folders: Folders.Interface, Sendable {
        public protocol Interface {
            var files: MailchimpContracts2.FileManager.Folders.Files { get }
            func list(_ query: MailchimpContracts2.FileManager.Folders.Request.ListQuery) async throws(Mailchimp.Failure) -> MailchimpContracts2.FileManager.Folders.Reply.List
            func create(_ request: MailchimpContracts2.FileManager.Folders.Request.Create) async throws(Mailchimp.Failure) -> MailchimpContracts2.FileManager.Folders.Reply.Create
            func get(folderId: String, _ query: MailchimpContracts2.FileManager.Folders.Request.GetQuery) async throws(Mailchimp.Failure) -> MailchimpContracts2.FileManager.Folders.Reply.Get
            func update(folderId: String, _ request: MailchimpContracts2.FileManager.Folders.Request.Update) async throws(Mailchimp.Failure) -> MailchimpContracts2.FileManager.Folders.Reply.Update
            func delete(folderId: String) async throws(Mailchimp.Failure)
        }
    }
}

extension MailchimpContracts2.FileManager.Folders: HTTP.Interface {}

extension MailchimpContracts2.FileManager.Folders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/file-manager/folders"
        HTTP.Query.form(MailchimpContracts2.FileManager.Folders.Request.ListQuery.self)
    }
}

extension MailchimpContracts2.FileManager.Folders.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "3.0/file-manager/folders"
        HTTP.Body.json(MailchimpContracts2.FileManager.Folders.Request.Create.self)
    }
}

extension MailchimpContracts2.FileManager.Folders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/file-manager/folders"
        \.folderId
        HTTP.Query.form(MailchimpContracts2.FileManager.Folders.Request.GetQuery.self)
    }
}

extension MailchimpContracts2.FileManager.Folders.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "3.0/file-manager/folders"
        \.folderId
        HTTP.Body.json(MailchimpContracts2.FileManager.Folders.Request.Update.self)
    }
}

extension MailchimpContracts2.FileManager.Folders.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "3.0/file-manager/folders"
        \.folderId
    }
}

extension MailchimpContracts2.FileManager.Folders {
    public enum Request {}
}

extension MailchimpContracts2.FileManager.Folders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: Mailchimp.Joined<String>?
        public var excludeFields: Mailchimp.Joined<String>?
        public var count: Int64?
        public var offset: Int64?
        public var createdBy: String?
        public var beforeCreatedAt: String?
        public var sinceCreatedAt: String?

        public init(
            fields: Mailchimp.Joined<String>? = nil,
            excludeFields: Mailchimp.Joined<String>? = nil,
            count: Int64? = nil,
            offset: Int64? = nil,
            createdBy: String? = nil,
            beforeCreatedAt: String? = nil,
            sinceCreatedAt: String? = nil
        ) {
            self.fields = fields
            self.excludeFields = excludeFields
            self.count = count
            self.offset = offset
            self.createdBy = createdBy
            self.beforeCreatedAt = beforeCreatedAt
            self.sinceCreatedAt = sinceCreatedAt
        }
    }
}

extension MailchimpContracts2.FileManager.Folders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension MailchimpContracts2.FileManager.Folders.Request {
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

extension MailchimpContracts2.FileManager.Folders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension MailchimpContracts2.FileManager.Folders {
    public enum Reply {}
}

extension MailchimpContracts2.FileManager.Folders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts2.FileManager.Folders.Reply.List.Links]?
        public var folders: [MailchimpContracts2.FileManager.Folders.Reply.List.Folders]?
        public var totalItems: Int64?

        public init(links: [MailchimpContracts2.FileManager.Folders.Reply.List.Links]? = nil, folders: [MailchimpContracts2.FileManager.Folders.Reply.List.Folders]? = nil, totalItems: Int64? = nil) {
            self.links = links
            self.folders = folders
            self.totalItems = totalItems
        }
    }
}

extension MailchimpContracts2.FileManager.Folders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts2.FileManager.Folders.Reply.Create.Links]?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdBy: String?
        public var fileCount: Int64?
        public var id: Int64?
        public var name: String?

        public init(
            links: [MailchimpContracts2.FileManager.Folders.Reply.Create.Links]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBy: String? = nil,
            fileCount: Int64? = nil,
            id: Int64? = nil,
            name: String? = nil
        ) {
            self.links = links
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.fileCount = fileCount
            self.id = id
            self.name = name
        }
    }
}

extension MailchimpContracts2.FileManager.Folders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts2.FileManager.Folders.Reply.Get.Links]?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdBy: String?
        public var fileCount: Int64?
        public var id: Int64?
        public var name: String?

        public init(
            links: [MailchimpContracts2.FileManager.Folders.Reply.Get.Links]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBy: String? = nil,
            fileCount: Int64? = nil,
            id: Int64? = nil,
            name: String? = nil
        ) {
            self.links = links
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.fileCount = fileCount
            self.id = id
            self.name = name
        }
    }
}

extension MailchimpContracts2.FileManager.Folders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts2.FileManager.Folders.Reply.Update.Links]?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdBy: String?
        public var fileCount: Int64?
        public var id: Int64?
        public var name: String?

        public init(
            links: [MailchimpContracts2.FileManager.Folders.Reply.Update.Links]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBy: String? = nil,
            fileCount: Int64? = nil,
            id: Int64? = nil,
            name: String? = nil
        ) {
            self.links = links
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.fileCount = fileCount
            self.id = id
            self.name = name
        }
    }
}

extension MailchimpContracts2.FileManager.Folders.Reply.List.Links.Method {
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

extension MailchimpContracts2.FileManager.Folders.Reply.List.Links {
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

extension MailchimpContracts2.FileManager.Folders.Reply.List.Folders.Links.Method {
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

extension MailchimpContracts2.FileManager.Folders.Reply.List.Folders.Links {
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

extension MailchimpContracts2.FileManager.Folders.Reply.List.Folders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts2.FileManager.Folders.Reply.List.Folders.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(
            href: String? = nil,
            method: MailchimpContracts2.FileManager.Folders.Reply.List.Folders.Links.Method? = nil,
            rel: String? = nil,
            schema: String? = nil,
            targetSchema: String? = nil
        ) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension MailchimpContracts2.FileManager.Folders.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts2.FileManager.Folders.Reply.List.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts2.FileManager.Folders.Reply.List.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension MailchimpContracts2.FileManager.Folders.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Folders: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts2.FileManager.Folders.Reply.List.Folders.Links]?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdBy: String?
        public var fileCount: Int64?
        public var id: Int64?
        public var name: String?

        public init(
            links: [MailchimpContracts2.FileManager.Folders.Reply.List.Folders.Links]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBy: String? = nil,
            fileCount: Int64? = nil,
            id: Int64? = nil,
            name: String? = nil
        ) {
            self.links = links
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.fileCount = fileCount
            self.id = id
            self.name = name
        }
    }
}

extension MailchimpContracts2.FileManager.Folders.Reply.Create.Links.Method {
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

extension MailchimpContracts2.FileManager.Folders.Reply.Create.Links {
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

extension MailchimpContracts2.FileManager.Folders.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts2.FileManager.Folders.Reply.Create.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts2.FileManager.Folders.Reply.Create.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension MailchimpContracts2.FileManager.Folders.Reply.Get.Links.Method {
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

extension MailchimpContracts2.FileManager.Folders.Reply.Get.Links {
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

extension MailchimpContracts2.FileManager.Folders.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts2.FileManager.Folders.Reply.Get.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts2.FileManager.Folders.Reply.Get.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension MailchimpContracts2.FileManager.Folders.Reply.Update.Links.Method {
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

extension MailchimpContracts2.FileManager.Folders.Reply.Update.Links {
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

extension MailchimpContracts2.FileManager.Folders.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts2.FileManager.Folders.Reply.Update.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts2.FileManager.Folders.Reply.Update.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}
