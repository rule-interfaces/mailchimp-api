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
    public struct Templates: Templates.Interface, Sendable {
        public protocol Interface {
            var defaultContent: MailchimpContracts4.Templates.DefaultContent { get }
            func list(_ query: MailchimpContracts4.Templates.Request.ListQuery) async throws(Mailchimp.Failure) -> MailchimpContracts4.Templates.Reply.List
            func create(_ request: MailchimpContracts4.Templates.Request.Create) async throws(Mailchimp.Failure) -> Mailchimp.TemplateInstance
            func get(templateId: String, _ query: MailchimpContracts4.Templates.Request.GetQuery) async throws(Mailchimp.Failure) -> Mailchimp.TemplateInstance
            func update(templateId: String, _ request: MailchimpContracts4.Templates.Request.Update) async throws(Mailchimp.Failure) -> Mailchimp.TemplateInstance
            func delete(templateId: String) async throws(Mailchimp.Failure)
        }
    }
}

extension MailchimpContracts4.Templates: HTTP.Interface {}

extension MailchimpContracts4.Templates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/templates"
        HTTP.Query.form(MailchimpContracts4.Templates.Request.ListQuery.self)
    }
}

extension MailchimpContracts4.Templates.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "3.0/templates"
        HTTP.Body.json(MailchimpContracts4.Templates.Request.Create.self)
    }
}

extension MailchimpContracts4.Templates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/templates"
        \.templateId
        HTTP.Query.form(MailchimpContracts4.Templates.Request.GetQuery.self)
    }
}

extension MailchimpContracts4.Templates.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "3.0/templates"
        \.templateId
        HTTP.Body.json(MailchimpContracts4.Templates.Request.Update.self)
    }
}

extension MailchimpContracts4.Templates.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "3.0/templates"
        \.templateId
    }
}

extension MailchimpContracts4.Templates {
    public enum Request {}
}

extension MailchimpContracts4.Templates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: Mailchimp.Joined<String>?
        public var excludeFields: Mailchimp.Joined<String>?
        public var count: Int64?
        public var offset: Int64?
        public var createdBy: String?
        public var sinceDateCreated: String?
        public var beforeDateCreated: String?
        public var type: String?
        public var category: String?
        public var folderId: String?
        public var sortField: MailchimpContracts4.Templates.Request.ListQuery.SortField?
        public var contentType: MailchimpContracts4.Templates.Request.ListQuery.ContentType?
        public var sortDir: MailchimpContracts4.Templates.Request.ListQuery.SortDir?

        public init(
            fields: Mailchimp.Joined<String>? = nil,
            excludeFields: Mailchimp.Joined<String>? = nil,
            count: Int64? = nil,
            offset: Int64? = nil,
            createdBy: String? = nil,
            sinceDateCreated: String? = nil,
            beforeDateCreated: String? = nil,
            type: String? = nil,
            category: String? = nil,
            folderId: String? = nil,
            sortField: MailchimpContracts4.Templates.Request.ListQuery.SortField? = nil,
            contentType: MailchimpContracts4.Templates.Request.ListQuery.ContentType? = nil,
            sortDir: MailchimpContracts4.Templates.Request.ListQuery.SortDir? = nil
        ) {
            self.fields = fields
            self.excludeFields = excludeFields
            self.count = count
            self.offset = offset
            self.createdBy = createdBy
            self.sinceDateCreated = sinceDateCreated
            self.beforeDateCreated = beforeDateCreated
            self.type = type
            self.category = category
            self.folderId = folderId
            self.sortField = sortField
            self.contentType = contentType
            self.sortDir = sortDir
        }
    }
}

extension MailchimpContracts4.Templates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var html: String
        public var name: String
        public var folderId: String?

        public init(html: String, name: String, folderId: String? = nil) {
            self.html = html
            self.name = name
            self.folderId = folderId
        }
    }
}

extension MailchimpContracts4.Templates.Request {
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

extension MailchimpContracts4.Templates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var folderId: String?
        public var html: String?
        public var name: String?

        public init(folderId: String? = nil, html: String? = nil, name: String? = nil) {
            self.folderId = folderId
            self.html = html
            self.name = name
        }
    }
}

extension MailchimpContracts4.Templates {
    public enum Reply {}
}

extension MailchimpContracts4.Templates.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts4.Templates.Reply.List.Links]?
        public var templates: [Mailchimp.TemplateInstance]?
        public var totalItems: Int64?

        public init(links: [MailchimpContracts4.Templates.Reply.List.Links]? = nil, templates: [Mailchimp.TemplateInstance]? = nil, totalItems: Int64? = nil) {
            self.links = links
            self.templates = templates
            self.totalItems = totalItems
        }
    }
}

extension MailchimpContracts4.Templates.Request.ListQuery.SortField {
    public var description: String { rawValue }
}

extension MailchimpContracts4.Templates.Request.ListQuery.ContentType {
    public var description: String { rawValue }
}

extension MailchimpContracts4.Templates.Request.ListQuery.SortDir {
    public var description: String { rawValue }
}

extension MailchimpContracts4.Templates.Request.ListQuery {
    public enum SortField: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case dateCreated = "date_created"
        case dateEdited = "date_edited"
        case name
    }
}

extension MailchimpContracts4.Templates.Request.ListQuery {
    public enum ContentType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case html
        case template
        case multichannel
    }
}

extension MailchimpContracts4.Templates.Request.ListQuery {
    public enum SortDir: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case desc = "DESC"
    }
}

extension MailchimpContracts4.Templates.Reply.List.Links.Method {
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

extension MailchimpContracts4.Templates.Reply.List.Links {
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

extension MailchimpContracts4.Templates.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts4.Templates.Reply.List.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts4.Templates.Reply.List.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}
