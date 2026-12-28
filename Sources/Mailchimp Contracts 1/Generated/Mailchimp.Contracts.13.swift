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

extension MailchimpContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AuthorizedApps: AuthorizedApps.Interface, Sendable {
        public protocol Interface {
            func list(_ query: MailchimpContracts1.AuthorizedApps.Request.ListQuery) async throws(Mailchimp.Failure) -> MailchimpContracts1.AuthorizedApps.Reply.List
            func get(appId: String, _ query: MailchimpContracts1.AuthorizedApps.Request.GetQuery) async throws(Mailchimp.Failure) -> MailchimpContracts1.AuthorizedApps.Reply.Get
        }
    }
}

extension MailchimpContracts1.AuthorizedApps: HTTP.Interface {}

extension MailchimpContracts1.AuthorizedApps.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/authorized-apps"
        HTTP.Query.form(MailchimpContracts1.AuthorizedApps.Request.ListQuery.self)
    }
}

extension MailchimpContracts1.AuthorizedApps.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/authorized-apps"
        \.appId
        HTTP.Query.form(MailchimpContracts1.AuthorizedApps.Request.GetQuery.self)
    }
}

extension MailchimpContracts1.AuthorizedApps {
    public enum Request {}
}

extension MailchimpContracts1.AuthorizedApps.Request {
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

extension MailchimpContracts1.AuthorizedApps.Request {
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

extension MailchimpContracts1.AuthorizedApps {
    public enum Reply {}
}

extension MailchimpContracts1.AuthorizedApps.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts1.AuthorizedApps.Reply.List.Links]?
        public var apps: [MailchimpContracts1.AuthorizedApps.Reply.List.Apps]?
        public var totalItems: Int64?

        public init(links: [MailchimpContracts1.AuthorizedApps.Reply.List.Links]? = nil, apps: [MailchimpContracts1.AuthorizedApps.Reply.List.Apps]? = nil, totalItems: Int64? = nil) {
            self.links = links
            self.apps = apps
            self.totalItems = totalItems
        }
    }
}

extension MailchimpContracts1.AuthorizedApps.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts1.AuthorizedApps.Reply.Get.Links]?
        public var description: String?
        public var id: Int64?
        public var name: String?
        public var users: [String]?

        public init(links: [MailchimpContracts1.AuthorizedApps.Reply.Get.Links]? = nil, description: String? = nil, id: Int64? = nil, name: String? = nil, users: [String]? = nil) {
            self.links = links
            self.description = description
            self.id = id
            self.name = name
            self.users = users
        }
    }
}

extension MailchimpContracts1.AuthorizedApps.Reply.List.Links.Method {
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

extension MailchimpContracts1.AuthorizedApps.Reply.List.Links {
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

extension MailchimpContracts1.AuthorizedApps.Reply.List.Apps.Links.Method {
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

extension MailchimpContracts1.AuthorizedApps.Reply.List.Apps.Links {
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

extension MailchimpContracts1.AuthorizedApps.Reply.List.Apps {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts1.AuthorizedApps.Reply.List.Apps.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts1.AuthorizedApps.Reply.List.Apps.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension MailchimpContracts1.AuthorizedApps.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts1.AuthorizedApps.Reply.List.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts1.AuthorizedApps.Reply.List.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension MailchimpContracts1.AuthorizedApps.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Apps: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts1.AuthorizedApps.Reply.List.Apps.Links]?
        public var description: String?
        public var id: Int64?
        public var name: String?
        public var users: [String]?

        public init(links: [MailchimpContracts1.AuthorizedApps.Reply.List.Apps.Links]? = nil, description: String? = nil, id: Int64? = nil, name: String? = nil, users: [String]? = nil) {
            self.links = links
            self.description = description
            self.id = id
            self.name = name
            self.users = users
        }
    }
}

extension MailchimpContracts1.AuthorizedApps.Reply.Get.Links.Method {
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

extension MailchimpContracts1.AuthorizedApps.Reply.Get.Links {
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

extension MailchimpContracts1.AuthorizedApps.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts1.AuthorizedApps.Reply.Get.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts1.AuthorizedApps.Reply.Get.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}
