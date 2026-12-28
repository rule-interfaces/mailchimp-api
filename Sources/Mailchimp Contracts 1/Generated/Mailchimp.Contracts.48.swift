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
    public struct Conversations: Conversations.Interface, Sendable {
        public protocol Interface {
            var messages: MailchimpContracts1.Conversations.Messages { get }
            func list(_ query: MailchimpContracts1.Conversations.Request.ListQuery) async throws(Mailchimp.Failure) -> MailchimpContracts1.Conversations.Reply.List
            func get(conversationId: String, _ query: MailchimpContracts1.Conversations.Request.GetQuery) async throws(Mailchimp.Failure) -> Mailchimp.Conversation
        }
    }
}

extension MailchimpContracts1.Conversations: HTTP.Interface {}

extension MailchimpContracts1.Conversations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/conversations"
        HTTP.Query.form(MailchimpContracts1.Conversations.Request.ListQuery.self)
    }
}

extension MailchimpContracts1.Conversations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/conversations"
        \.conversationId
        HTTP.Query.form(MailchimpContracts1.Conversations.Request.GetQuery.self)
    }
}

extension MailchimpContracts1.Conversations {
    public enum Request {}
}

extension MailchimpContracts1.Conversations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: Mailchimp.Joined<String>?
        public var excludeFields: Mailchimp.Joined<String>?
        public var count: Int64?
        public var offset: Int64?
        public var hasUnreadMessages: MailchimpContracts1.Conversations.Request.ListQuery.HasUnreadMessages?
        public var listId: String?
        public var campaignId: String?

        public init(
            fields: Mailchimp.Joined<String>? = nil,
            excludeFields: Mailchimp.Joined<String>? = nil,
            count: Int64? = nil,
            offset: Int64? = nil,
            hasUnreadMessages: MailchimpContracts1.Conversations.Request.ListQuery.HasUnreadMessages? = nil,
            listId: String? = nil,
            campaignId: String? = nil
        ) {
            self.fields = fields
            self.excludeFields = excludeFields
            self.count = count
            self.offset = offset
            self.hasUnreadMessages = hasUnreadMessages
            self.listId = listId
            self.campaignId = campaignId
        }
    }
}

extension MailchimpContracts1.Conversations.Request {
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

extension MailchimpContracts1.Conversations {
    public enum Reply {}
}

extension MailchimpContracts1.Conversations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts1.Conversations.Reply.List.Links]?
        public var conversations: [Mailchimp.Conversation]?
        public var totalItems: Int64?

        public init(links: [MailchimpContracts1.Conversations.Reply.List.Links]? = nil, conversations: [Mailchimp.Conversation]? = nil, totalItems: Int64? = nil) {
            self.links = links
            self.conversations = conversations
            self.totalItems = totalItems
        }
    }
}

extension MailchimpContracts1.Conversations.Request.ListQuery.HasUnreadMessages {
    public var description: String { rawValue }
}

extension MailchimpContracts1.Conversations.Request.ListQuery {
    public enum HasUnreadMessages: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension MailchimpContracts1.Conversations.Reply.List.Links.Method {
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

extension MailchimpContracts1.Conversations.Reply.List.Links {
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

extension MailchimpContracts1.Conversations.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts1.Conversations.Reply.List.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts1.Conversations.Reply.List.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}
