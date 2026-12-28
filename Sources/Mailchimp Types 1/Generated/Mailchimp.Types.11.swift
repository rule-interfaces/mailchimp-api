public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Mailchimp_Publications

extension Mailchimp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationMessage: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [Mailchimp.ConversationMessage.Links]?
        public var conversationId: String?
        public var fromEmail: String?
        public var fromLabel: String?
        public var id: String?
        public var listId: Int64?
        public var message: String?
        public var read: Bool?
        public var subject: String?
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            links: [Mailchimp.ConversationMessage.Links]? = nil,
            conversationId: String? = nil,
            fromEmail: String? = nil,
            fromLabel: String? = nil,
            id: String? = nil,
            listId: Int64? = nil,
            message: String? = nil,
            read: Bool? = nil,
            subject: String? = nil,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.links = links
            self.conversationId = conversationId
            self.fromEmail = fromEmail
            self.fromLabel = fromLabel
            self.id = id
            self.listId = listId
            self.message = message
            self.read = read
            self.subject = subject
            self.timestamp = timestamp
        }
    }
}

extension Mailchimp.ConversationMessage.Links.Method {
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

extension Mailchimp.ConversationMessage.Links {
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

extension Mailchimp.ConversationMessage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: Mailchimp.ConversationMessage.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: Mailchimp.ConversationMessage.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}
