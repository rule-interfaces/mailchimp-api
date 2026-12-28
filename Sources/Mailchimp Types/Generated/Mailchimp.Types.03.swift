import Coder_Macros
public import JSON
public import JSON_Macros
public import Mailchimp_Publications

extension Mailchimp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriberRemovedFromAutomationWorkflow: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [[Mailchimp.SubscriberRemovedFromAutomationWorkflow.Links]]?
        public var emailAddress: String?
        public var id: String?
        public var listId: String?
        public var workflowId: String?

        public init(links: [[Mailchimp.SubscriberRemovedFromAutomationWorkflow.Links]]? = nil, emailAddress: String? = nil, id: String? = nil, listId: String? = nil, workflowId: String? = nil) {
            self.links = links
            self.emailAddress = emailAddress
            self.id = id
            self.listId = listId
            self.workflowId = workflowId
        }
    }
}

extension Mailchimp.SubscriberRemovedFromAutomationWorkflow.Links.Method {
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

extension Mailchimp.SubscriberRemovedFromAutomationWorkflow.Links {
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

extension Mailchimp.SubscriberRemovedFromAutomationWorkflow {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: Mailchimp.SubscriberRemovedFromAutomationWorkflow.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: Mailchimp.SubscriberRemovedFromAutomationWorkflow.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}
