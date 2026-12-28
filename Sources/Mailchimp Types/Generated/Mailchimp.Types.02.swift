public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Mailchimp_Publications

extension Mailchimp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriberInAutomationQueue: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [[Mailchimp.SubscriberInAutomationQueue.Links]]?
        public var emailAddress: String?
        public var emailId: String?
        public var id: String?
        public var listId: String?
        public var listIsActive: Bool?
        public var nextSend: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var workflowId: String?

        public init(
            links: [[Mailchimp.SubscriberInAutomationQueue.Links]]? = nil,
            emailAddress: String? = nil,
            emailId: String? = nil,
            id: String? = nil,
            listId: String? = nil,
            listIsActive: Bool? = nil,
            nextSend: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            workflowId: String? = nil
        ) {
            self.links = links
            self.emailAddress = emailAddress
            self.emailId = emailId
            self.id = id
            self.listId = listId
            self.listIsActive = listIsActive
            self.nextSend = nextSend
            self.workflowId = workflowId
        }
    }
}

extension Mailchimp.SubscriberInAutomationQueue.Links.Method {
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

extension Mailchimp.SubscriberInAutomationQueue.Links {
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

extension Mailchimp.SubscriberInAutomationQueue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: Mailchimp.SubscriberInAutomationQueue.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: Mailchimp.SubscriberInAutomationQueue.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}
