public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Mailchimp_Publications

extension Mailchimp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conversation: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [Mailchimp.Conversation.Links]?
        public var campaignId: String?
        public var fromEmail: String?
        public var fromLabel: String?
        public var id: String?
        public var lastMessage: Mailchimp.Conversation.LastMessage?
        public var listId: String?
        public var messageCount: Int64?
        public var subject: String?
        public var unreadMessages: Int64?

        public init(
            links: [Mailchimp.Conversation.Links]? = nil,
            campaignId: String? = nil,
            fromEmail: String? = nil,
            fromLabel: String? = nil,
            id: String? = nil,
            lastMessage: Mailchimp.Conversation.LastMessage? = nil,
            listId: String? = nil,
            messageCount: Int64? = nil,
            subject: String? = nil,
            unreadMessages: Int64? = nil
        ) {
            self.links = links
            self.campaignId = campaignId
            self.fromEmail = fromEmail
            self.fromLabel = fromLabel
            self.id = id
            self.lastMessage = lastMessage
            self.listId = listId
            self.messageCount = messageCount
            self.subject = subject
            self.unreadMessages = unreadMessages
        }
    }
}

extension Mailchimp.Conversation.Links.Method {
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

extension Mailchimp.Conversation.Links {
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

extension Mailchimp.Conversation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: Mailchimp.Conversation.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: Mailchimp.Conversation.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension Mailchimp.Conversation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LastMessage: Hashable, Sendable, JSON.Coded {
        public var fromEmail: String?
        public var fromLabel: String?
        public var message: String?
        public var read: Bool?
        public var subject: String?
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            fromEmail: String? = nil,
            fromLabel: String? = nil,
            message: String? = nil,
            read: Bool? = nil,
            subject: String? = nil,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.fromEmail = fromEmail
            self.fromLabel = fromLabel
            self.message = message
            self.read = read
            self.subject = subject
            self.timestamp = timestamp
        }
    }
}
