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

extension MailchimpContracts2.FileManager {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Files: Files.Interface, Sendable {
        public protocol Interface {
            func list(_ query: MailchimpContracts2.FileManager.Files.Request.ListQuery) async throws(Mailchimp.Failure) -> MailchimpContracts2.FileManager.Files.Reply.List
            func create(_ request: MailchimpContracts2.FileManager.Files.Request.Create) async throws(Mailchimp.Failure) -> Mailchimp.GalleryFile
            func get(fileId: String, _ query: MailchimpContracts2.FileManager.Files.Request.GetQuery) async throws(Mailchimp.Failure) -> Mailchimp.GalleryFile
            func update(fileId: String, _ request: MailchimpContracts2.FileManager.Files.Request.Update) async throws(Mailchimp.Failure) -> Mailchimp.GalleryFile
            func delete(fileId: String) async throws(Mailchimp.Failure)
        }
    }
}

extension MailchimpContracts2.FileManager.Files: HTTP.Interface {}

extension MailchimpContracts2.FileManager.Files.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/file-manager/files"
        HTTP.Query.form(MailchimpContracts2.FileManager.Files.Request.ListQuery.self)
    }
}

extension MailchimpContracts2.FileManager.Files.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "3.0/file-manager/files"
        HTTP.Body.json(MailchimpContracts2.FileManager.Files.Request.Create.self)
    }
}

extension MailchimpContracts2.FileManager.Files.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/file-manager/files"
        \.fileId
        HTTP.Query.form(MailchimpContracts2.FileManager.Files.Request.GetQuery.self)
    }
}

extension MailchimpContracts2.FileManager.Files.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "3.0/file-manager/files"
        \.fileId
        HTTP.Body.json(MailchimpContracts2.FileManager.Files.Request.Update.self)
    }
}

extension MailchimpContracts2.FileManager.Files.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "3.0/file-manager/files"
        \.fileId
    }
}

extension MailchimpContracts2.FileManager.Files {
    public enum Request {}
}

extension MailchimpContracts2.FileManager.Files.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: Mailchimp.Joined<String>?
        public var excludeFields: Mailchimp.Joined<String>?
        public var count: Int64?
        public var offset: Int64?
        public var type: String?
        public var createdBy: String?
        public var beforeCreatedAt: String?
        public var sinceCreatedAt: String?
        public var sortField: MailchimpContracts2.FileManager.Files.Request.ListQuery.SortField?
        public var sortDir: MailchimpContracts2.FileManager.Files.Request.ListQuery.SortDir?

        public init(
            fields: Mailchimp.Joined<String>? = nil,
            excludeFields: Mailchimp.Joined<String>? = nil,
            count: Int64? = nil,
            offset: Int64? = nil,
            type: String? = nil,
            createdBy: String? = nil,
            beforeCreatedAt: String? = nil,
            sinceCreatedAt: String? = nil,
            sortField: MailchimpContracts2.FileManager.Files.Request.ListQuery.SortField? = nil,
            sortDir: MailchimpContracts2.FileManager.Files.Request.ListQuery.SortDir? = nil
        ) {
            self.fields = fields
            self.excludeFields = excludeFields
            self.count = count
            self.offset = offset
            self.type = type
            self.createdBy = createdBy
            self.beforeCreatedAt = beforeCreatedAt
            self.sinceCreatedAt = sinceCreatedAt
            self.sortField = sortField
            self.sortDir = sortDir
        }
    }
}

extension MailchimpContracts2.FileManager.Files.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var fileData: String
        public var name: String
        public var folderId: Int64?

        public init(fileData: String, name: String, folderId: Int64? = nil) {
            self.fileData = fileData
            self.name = name
            self.folderId = folderId
        }
    }
}

extension MailchimpContracts2.FileManager.Files.Request {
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

extension MailchimpContracts2.FileManager.Files.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var folderId: Int64?
        public var name: String?

        public init(folderId: Int64? = nil, name: String? = nil) {
            self.folderId = folderId
            self.name = name
        }
    }
}

extension MailchimpContracts2.FileManager.Files {
    public enum Reply {}
}

extension MailchimpContracts2.FileManager.Files.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts2.FileManager.Files.Reply.List.Links]?
        public var files: [Mailchimp.GalleryFile]?
        public var totalFileSize: Double?
        public var totalItems: Int64?

        public init(links: [MailchimpContracts2.FileManager.Files.Reply.List.Links]? = nil, files: [Mailchimp.GalleryFile]? = nil, totalFileSize: Double? = nil, totalItems: Int64? = nil) {
            self.links = links
            self.files = files
            self.totalFileSize = totalFileSize
            self.totalItems = totalItems
        }
    }
}

extension MailchimpContracts2.FileManager.Files.Request.ListQuery.SortField {
    public var description: String { rawValue }
}

extension MailchimpContracts2.FileManager.Files.Request.ListQuery.SortDir {
    public var description: String { rawValue }
}

extension MailchimpContracts2.FileManager.Files.Request.ListQuery {
    public enum SortField: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case addedDate = "added_date"
        case name
        case size
    }
}

extension MailchimpContracts2.FileManager.Files.Request.ListQuery {
    public enum SortDir: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case desc = "DESC"
    }
}

extension MailchimpContracts2.FileManager.Files.Reply.List.Links.Method {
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

extension MailchimpContracts2.FileManager.Files.Reply.List.Links {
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

extension MailchimpContracts2.FileManager.Files.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts2.FileManager.Files.Reply.List.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts2.FileManager.Files.Reply.List.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}
