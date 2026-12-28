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
public import Mailchimp_Types_1

extension MailchimpContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CampaignFolders: CampaignFolders.Interface, Sendable {
        public protocol Interface {
            func get(_ query: MailchimpContracts1.CampaignFolders.Request.GetQuery) async throws(Mailchimp.Failure) -> Mailchimp.CampaignFolders
            func create(_ request: MailchimpContracts1.CampaignFolders.Request.Create) async throws(Mailchimp.Failure) -> Mailchimp.CampaignFolders
            func get(folderId: String, _ query: MailchimpContracts1.CampaignFolders.Request.GetFolderIdQuery) async throws(Mailchimp.Failure) -> MailchimpContracts1.CampaignFolders.Reply.GetFolderId
            func update(folderId: String, _ request: MailchimpContracts1.CampaignFolders.Request.Update) async throws(Mailchimp.Failure) -> MailchimpContracts1.CampaignFolders.Reply.Update
            func delete(folderId: String) async throws(Mailchimp.Failure)
        }
    }
}

extension MailchimpContracts1.CampaignFolders: HTTP.Interface {}

extension MailchimpContracts1.CampaignFolders.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/campaign-folders"
        HTTP.Query.form(MailchimpContracts1.CampaignFolders.Request.GetQuery.self)
    }
}

extension MailchimpContracts1.CampaignFolders.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "3.0/campaign-folders"
        HTTP.Body.json(MailchimpContracts1.CampaignFolders.Request.Create.self)
    }
}

extension MailchimpContracts1.CampaignFolders.GetFolderId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/campaign-folders"
        \.folderId
        HTTP.Query.form(MailchimpContracts1.CampaignFolders.Request.GetFolderIdQuery.self)
    }
}

extension MailchimpContracts1.CampaignFolders.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "3.0/campaign-folders"
        \.folderId
        HTTP.Body.json(MailchimpContracts1.CampaignFolders.Request.Update.self)
    }
}

extension MailchimpContracts1.CampaignFolders.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "3.0/campaign-folders"
        \.folderId
    }
}

extension MailchimpContracts1.CampaignFolders {
    public enum Request {}
}

extension MailchimpContracts1.CampaignFolders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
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

extension MailchimpContracts1.CampaignFolders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension MailchimpContracts1.CampaignFolders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetFolderIdQuery: Hashable, Sendable, Form.Coded {
        public var fields: Mailchimp.Joined<String>?
        public var excludeFields: Mailchimp.Joined<String>?

        public init(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) {
            self.fields = fields
            self.excludeFields = excludeFields
        }
    }
}

extension MailchimpContracts1.CampaignFolders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension MailchimpContracts1.CampaignFolders {
    public enum Reply {}
}

extension MailchimpContracts1.CampaignFolders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetFolderId: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts1.CampaignFolders.Reply.GetFolderId.Links]?
        public var count: Int64?
        public var id: String?
        public var name: String?

        public init(links: [MailchimpContracts1.CampaignFolders.Reply.GetFolderId.Links]? = nil, count: Int64? = nil, id: String? = nil, name: String? = nil) {
            self.links = links
            self.count = count
            self.id = id
            self.name = name
        }
    }
}

extension MailchimpContracts1.CampaignFolders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts1.CampaignFolders.Reply.Update.Links]?
        public var count: Int64?
        public var id: String?
        public var name: String?

        public init(links: [MailchimpContracts1.CampaignFolders.Reply.Update.Links]? = nil, count: Int64? = nil, id: String? = nil, name: String? = nil) {
            self.links = links
            self.count = count
            self.id = id
            self.name = name
        }
    }
}

extension MailchimpContracts1.CampaignFolders.Reply.GetFolderId.Links.Method {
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

extension MailchimpContracts1.CampaignFolders.Reply.GetFolderId.Links {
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

extension MailchimpContracts1.CampaignFolders.Reply.GetFolderId {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts1.CampaignFolders.Reply.GetFolderId.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts1.CampaignFolders.Reply.GetFolderId.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension MailchimpContracts1.CampaignFolders.Reply.Update.Links.Method {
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

extension MailchimpContracts1.CampaignFolders.Reply.Update.Links {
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

extension MailchimpContracts1.CampaignFolders.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts1.CampaignFolders.Reply.Update.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts1.CampaignFolders.Reply.Update.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}
