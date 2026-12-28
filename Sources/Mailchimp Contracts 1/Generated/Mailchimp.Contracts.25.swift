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
    public struct BatchWebhooks: BatchWebhooks.Interface, Sendable {
        public protocol Interface {
            func list(_ query: MailchimpContracts1.BatchWebhooks.Request.ListQuery) async throws(Mailchimp.Failure) -> MailchimpContracts1.BatchWebhooks.Reply.List
            func create(_ request: MailchimpContracts1.BatchWebhooks.Request.Create) async throws(Mailchimp.Failure) -> MailchimpContracts1.BatchWebhooks.Reply.Create
            func get(batchWebhookId: String, _ query: MailchimpContracts1.BatchWebhooks.Request.GetQuery) async throws(Mailchimp.Failure) -> Mailchimp.BatchWebhook
            func update(batchWebhookId: String, _ request: MailchimpContracts1.BatchWebhooks.Request.Update) async throws(Mailchimp.Failure) -> Mailchimp.BatchWebhook
            func delete(batchWebhookId: String) async throws(Mailchimp.Failure)
        }
    }
}

extension MailchimpContracts1.BatchWebhooks: HTTP.Interface {}

extension MailchimpContracts1.BatchWebhooks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/batch-webhooks"
        HTTP.Query.form(MailchimpContracts1.BatchWebhooks.Request.ListQuery.self)
    }
}

extension MailchimpContracts1.BatchWebhooks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "3.0/batch-webhooks"
        HTTP.Body.json(MailchimpContracts1.BatchWebhooks.Request.Create.self)
    }
}

extension MailchimpContracts1.BatchWebhooks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/batch-webhooks"
        \.batchWebhookId
        HTTP.Query.form(MailchimpContracts1.BatchWebhooks.Request.GetQuery.self)
    }
}

extension MailchimpContracts1.BatchWebhooks.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "3.0/batch-webhooks"
        \.batchWebhookId
        HTTP.Body.json(MailchimpContracts1.BatchWebhooks.Request.Update.self)
    }
}

extension MailchimpContracts1.BatchWebhooks.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "3.0/batch-webhooks"
        \.batchWebhookId
    }
}

extension MailchimpContracts1.BatchWebhooks {
    public enum Request {}
}

extension MailchimpContracts1.BatchWebhooks.Request {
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

extension MailchimpContracts1.BatchWebhooks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var enabled: Bool?

        public init(url: String, enabled: Bool? = nil) {
            self.url = url
            self.enabled = enabled
        }
    }
}

extension MailchimpContracts1.BatchWebhooks.Request {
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

extension MailchimpContracts1.BatchWebhooks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var url: String?

        public init(enabled: Bool? = nil, url: String? = nil) {
            self.enabled = enabled
            self.url = url
        }
    }
}

extension MailchimpContracts1.BatchWebhooks {
    public enum Reply {}
}

extension MailchimpContracts1.BatchWebhooks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts1.BatchWebhooks.Reply.List.Links]?
        public var totalItems: Int64?
        public var webhooks: [Mailchimp.BatchWebhook]?

        public init(links: [MailchimpContracts1.BatchWebhooks.Reply.List.Links]? = nil, totalItems: Int64? = nil, webhooks: [Mailchimp.BatchWebhook]? = nil) {
            self.links = links
            self.totalItems = totalItems
            self.webhooks = webhooks
        }
    }
}

extension MailchimpContracts1.BatchWebhooks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [[MailchimpContracts1.BatchWebhooks.Reply.Create.Links]]?
        public var enabled: Bool?
        public var id: String?
        public var signingEnabled: Bool?
        public var url: String?
        public var signingSecret: String?

        public init(
            links: [[MailchimpContracts1.BatchWebhooks.Reply.Create.Links]]? = nil,
            enabled: Bool? = nil,
            id: String? = nil,
            signingEnabled: Bool? = nil,
            url: String? = nil,
            signingSecret: String? = nil
        ) {
            self.links = links
            self.enabled = enabled
            self.id = id
            self.signingEnabled = signingEnabled
            self.url = url
            self.signingSecret = signingSecret
        }
    }
}

extension MailchimpContracts1.BatchWebhooks.Reply.List.Links.Method {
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

extension MailchimpContracts1.BatchWebhooks.Reply.List.Links {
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

extension MailchimpContracts1.BatchWebhooks.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts1.BatchWebhooks.Reply.List.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts1.BatchWebhooks.Reply.List.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension MailchimpContracts1.BatchWebhooks.Reply.Create.Links.Method {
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

extension MailchimpContracts1.BatchWebhooks.Reply.Create.Links {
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

extension MailchimpContracts1.BatchWebhooks.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts1.BatchWebhooks.Reply.Create.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts1.BatchWebhooks.Reply.Create.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}
