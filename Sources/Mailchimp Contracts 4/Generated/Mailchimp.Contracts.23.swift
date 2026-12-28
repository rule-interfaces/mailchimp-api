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

extension MailchimpContracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TemplateFolders: TemplateFolders.Interface, Sendable {
        public protocol Interface {
            func list(_ query: MailchimpContracts4.TemplateFolders.Request.ListQuery) async throws(Mailchimp.Failure) -> MailchimpContracts4.TemplateFolders.Reply.List
            func create(_ request: MailchimpContracts4.TemplateFolders.Request.Create) async throws(Mailchimp.Failure) -> MailchimpContracts4.TemplateFolders.Reply.Create
            func get(folderId: String, _ query: MailchimpContracts4.TemplateFolders.Request.GetQuery) async throws(Mailchimp.Failure) -> MailchimpContracts4.TemplateFolders.Reply.Get
            func update(folderId: String, _ request: MailchimpContracts4.TemplateFolders.Request.Update) async throws(Mailchimp.Failure) -> MailchimpContracts4.TemplateFolders.Reply.Update
            func delete(folderId: String) async throws(Mailchimp.Failure)
        }
    }
}

extension MailchimpContracts4.TemplateFolders: HTTP.Interface {}

extension MailchimpContracts4.TemplateFolders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/template-folders"
        HTTP.Query.form(MailchimpContracts4.TemplateFolders.Request.ListQuery.self)
    }
}

extension MailchimpContracts4.TemplateFolders.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "3.0/template-folders"
        HTTP.Body.json(MailchimpContracts4.TemplateFolders.Request.Create.self)
    }
}

extension MailchimpContracts4.TemplateFolders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/template-folders"
        \.folderId
        HTTP.Query.form(MailchimpContracts4.TemplateFolders.Request.GetQuery.self)
    }
}

extension MailchimpContracts4.TemplateFolders.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "3.0/template-folders"
        \.folderId
        HTTP.Body.json(MailchimpContracts4.TemplateFolders.Request.Update.self)
    }
}

extension MailchimpContracts4.TemplateFolders.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "3.0/template-folders"
        \.folderId
    }
}

extension MailchimpContracts4.TemplateFolders {
    public enum Request {}
}

extension MailchimpContracts4.TemplateFolders.Request {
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

extension MailchimpContracts4.TemplateFolders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension MailchimpContracts4.TemplateFolders.Request {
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

extension MailchimpContracts4.TemplateFolders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension MailchimpContracts4.TemplateFolders {
    public enum Reply {}
}

extension MailchimpContracts4.TemplateFolders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts4.TemplateFolders.Reply.List.Links]?
        public var folders: [MailchimpContracts4.TemplateFolders.Reply.List.Folders]?
        public var totalItems: Int64?

        public init(links: [MailchimpContracts4.TemplateFolders.Reply.List.Links]? = nil, folders: [MailchimpContracts4.TemplateFolders.Reply.List.Folders]? = nil, totalItems: Int64? = nil) {
            self.links = links
            self.folders = folders
            self.totalItems = totalItems
        }
    }
}

extension MailchimpContracts4.TemplateFolders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts4.TemplateFolders.Reply.Create.Links]?
        public var count: Int64?
        public var id: String?
        public var name: String?

        public init(links: [MailchimpContracts4.TemplateFolders.Reply.Create.Links]? = nil, count: Int64? = nil, id: String? = nil, name: String? = nil) {
            self.links = links
            self.count = count
            self.id = id
            self.name = name
        }
    }
}

extension MailchimpContracts4.TemplateFolders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts4.TemplateFolders.Reply.Get.Links]?
        public var count: Int64?
        public var id: String?
        public var name: String?

        public init(links: [MailchimpContracts4.TemplateFolders.Reply.Get.Links]? = nil, count: Int64? = nil, id: String? = nil, name: String? = nil) {
            self.links = links
            self.count = count
            self.id = id
            self.name = name
        }
    }
}

extension MailchimpContracts4.TemplateFolders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts4.TemplateFolders.Reply.Update.Links]?
        public var count: Int64?
        public var id: String?
        public var name: String?

        public init(links: [MailchimpContracts4.TemplateFolders.Reply.Update.Links]? = nil, count: Int64? = nil, id: String? = nil, name: String? = nil) {
            self.links = links
            self.count = count
            self.id = id
            self.name = name
        }
    }
}

extension MailchimpContracts4.TemplateFolders.Reply.List.Links.Method {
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

extension MailchimpContracts4.TemplateFolders.Reply.List.Links {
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

extension MailchimpContracts4.TemplateFolders.Reply.List.Folders.Links.Method {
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

extension MailchimpContracts4.TemplateFolders.Reply.List.Folders.Links {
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

extension MailchimpContracts4.TemplateFolders.Reply.List.Folders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts4.TemplateFolders.Reply.List.Folders.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts4.TemplateFolders.Reply.List.Folders.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension MailchimpContracts4.TemplateFolders.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts4.TemplateFolders.Reply.List.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts4.TemplateFolders.Reply.List.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension MailchimpContracts4.TemplateFolders.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Folders: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts4.TemplateFolders.Reply.List.Folders.Links]?
        public var count: Int64?
        public var id: String?
        public var name: String?

        public init(links: [MailchimpContracts4.TemplateFolders.Reply.List.Folders.Links]? = nil, count: Int64? = nil, id: String? = nil, name: String? = nil) {
            self.links = links
            self.count = count
            self.id = id
            self.name = name
        }
    }
}

extension MailchimpContracts4.TemplateFolders.Reply.Create.Links.Method {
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

extension MailchimpContracts4.TemplateFolders.Reply.Create.Links {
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

extension MailchimpContracts4.TemplateFolders.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts4.TemplateFolders.Reply.Create.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts4.TemplateFolders.Reply.Create.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension MailchimpContracts4.TemplateFolders.Reply.Get.Links.Method {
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

extension MailchimpContracts4.TemplateFolders.Reply.Get.Links {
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

extension MailchimpContracts4.TemplateFolders.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts4.TemplateFolders.Reply.Get.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts4.TemplateFolders.Reply.Get.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension MailchimpContracts4.TemplateFolders.Reply.Update.Links.Method {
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

extension MailchimpContracts4.TemplateFolders.Reply.Update.Links {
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

extension MailchimpContracts4.TemplateFolders.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts4.TemplateFolders.Reply.Update.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts4.TemplateFolders.Reply.Update.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}
