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

extension MailchimpContracts1.Conversations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Messages: Messages.Interface, Sendable {
        public protocol Interface {
            func list(
                conversationId: String,
                _ query: MailchimpContracts1.Conversations.Messages.Request.ListQuery
            ) async throws(Mailchimp.Failure) -> MailchimpContracts1.Conversations.Messages.Reply.List
            func get(conversationId: String, messageId: String, _ query: MailchimpContracts1.Conversations.Messages.Request.GetQuery) async throws(Mailchimp.Failure) -> Mailchimp.ConversationMessage
        }
    }
}

extension MailchimpContracts1.Conversations.Messages: HTTP.Interface {}

extension MailchimpContracts1.Conversations.Messages.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/conversations"
        \.conversationId
        "messages"
        HTTP.Query.form(MailchimpContracts1.Conversations.Messages.Request.ListQuery.self)
    }
}

extension MailchimpContracts1.Conversations.Messages.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/conversations"
        \.conversationId
        "messages"
        \.messageId
        HTTP.Query.form(MailchimpContracts1.Conversations.Messages.Request.GetQuery.self)
    }
}

extension MailchimpContracts1.Conversations.Messages {
    public enum Request {}
}

extension MailchimpContracts1.Conversations.Messages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: Mailchimp.Joined<String>?
        public var excludeFields: Mailchimp.Joined<String>?
        public var isRead: MailchimpContracts1.Conversations.Messages.Request.ListQuery.IsRead?
        public var beforeTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sinceTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            fields: Mailchimp.Joined<String>? = nil,
            excludeFields: Mailchimp.Joined<String>? = nil,
            isRead: MailchimpContracts1.Conversations.Messages.Request.ListQuery.IsRead? = nil,
            beforeTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sinceTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.fields = fields
            self.excludeFields = excludeFields
            self.isRead = isRead
            self.beforeTimestamp = beforeTimestamp
            self.sinceTimestamp = sinceTimestamp
        }
    }
}

extension MailchimpContracts1.Conversations.Messages.Request {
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

extension MailchimpContracts1.Conversations.Messages {
    public enum Reply {}
}

extension MailchimpContracts1.Conversations.Messages.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts1.Conversations.Messages.Reply.List.Links]?
        public var conversationId: String?
        public var conversationMessages: [Mailchimp.ConversationMessage]?
        public var totalItems: Int64?

        public init(
            links: [MailchimpContracts1.Conversations.Messages.Reply.List.Links]? = nil,
            conversationId: String? = nil,
            conversationMessages: [Mailchimp.ConversationMessage]? = nil,
            totalItems: Int64? = nil
        ) {
            self.links = links
            self.conversationId = conversationId
            self.conversationMessages = conversationMessages
            self.totalItems = totalItems
        }
    }
}

extension MailchimpContracts1.Conversations.Messages.Request.ListQuery.IsRead {
    public var description: String { rawValue }
}

extension MailchimpContracts1.Conversations.Messages.Request.ListQuery {
    public enum IsRead: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension MailchimpContracts1.Conversations.Messages.Reply.List.Links.Method {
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

extension MailchimpContracts1.Conversations.Messages.Reply.List.Links {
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

extension MailchimpContracts1.Conversations.Messages.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts1.Conversations.Messages.Reply.List.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts1.Conversations.Messages.Reply.List.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}
