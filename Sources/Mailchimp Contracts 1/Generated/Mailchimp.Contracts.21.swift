public import Coder
import Coder_Macros
public import HTTP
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

extension MailchimpContracts1.Automations.Emails {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Queue: Queue.Interface, Sendable {
        public protocol Interface {
            func list(workflowId: String, workflowEmailId: String) async throws(Mailchimp.Failure) -> MailchimpContracts1.Automations.Emails.Queue.Reply.List
            func create(
                workflowId: String,
                workflowEmailId: String,
                _ request: MailchimpContracts1.Automations.Emails.Queue.Request.Create
            ) async throws(Mailchimp.Failure) -> Mailchimp.SubscriberInAutomationQueue
            func get(workflowId: String, workflowEmailId: String, subscriberHash: String) async throws(Mailchimp.Failure) -> Mailchimp.SubscriberInAutomationQueue
        }
    }
}

extension MailchimpContracts1.Automations.Emails.Queue: HTTP.Interface {}

extension MailchimpContracts1.Automations.Emails.Queue.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/automations"
        \.workflowId
        "emails"
        \.workflowEmailId
        "queue"
    }
}

extension MailchimpContracts1.Automations.Emails.Queue.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "3.0/automations"
        \.workflowId
        "emails"
        \.workflowEmailId
        "queue"
        HTTP.Body.json(MailchimpContracts1.Automations.Emails.Queue.Request.Create.self)
    }
}

extension MailchimpContracts1.Automations.Emails.Queue.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/automations"
        \.workflowId
        "emails"
        \.workflowEmailId
        "queue"
        \.subscriberHash
    }
}

extension MailchimpContracts1.Automations.Emails.Queue {
    public enum Request {}
}

extension MailchimpContracts1.Automations.Emails.Queue.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var emailAddress: String

        public init(emailAddress: String) {
            self.emailAddress = emailAddress
        }
    }
}

extension MailchimpContracts1.Automations.Emails.Queue {
    public enum Reply {}
}

extension MailchimpContracts1.Automations.Emails.Queue.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [[MailchimpContracts1.Automations.Emails.Queue.Reply.List.Links]]?
        public var emailId: String?
        public var queue: [MailchimpContracts1.Automations.Emails.Queue.Reply.List.Queue]?
        public var totalItems: Int64?
        public var workflowId: String?

        public init(
            links: [[MailchimpContracts1.Automations.Emails.Queue.Reply.List.Links]]? = nil,
            emailId: String? = nil,
            queue: [MailchimpContracts1.Automations.Emails.Queue.Reply.List.Queue]? = nil,
            totalItems: Int64? = nil,
            workflowId: String? = nil
        ) {
            self.links = links
            self.emailId = emailId
            self.queue = queue
            self.totalItems = totalItems
            self.workflowId = workflowId
        }
    }
}

extension MailchimpContracts1.Automations.Emails.Queue.Reply.List.Links.Method {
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

extension MailchimpContracts1.Automations.Emails.Queue.Reply.List.Links {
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

extension MailchimpContracts1.Automations.Emails.Queue.Reply.List.Queue.Links.Method {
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

extension MailchimpContracts1.Automations.Emails.Queue.Reply.List.Queue.Links {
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

extension MailchimpContracts1.Automations.Emails.Queue.Reply.List.Queue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts1.Automations.Emails.Queue.Reply.List.Queue.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(
            href: String? = nil,
            method: MailchimpContracts1.Automations.Emails.Queue.Reply.List.Queue.Links.Method? = nil,
            rel: String? = nil,
            schema: String? = nil,
            targetSchema: String? = nil
        ) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension MailchimpContracts1.Automations.Emails.Queue.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts1.Automations.Emails.Queue.Reply.List.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts1.Automations.Emails.Queue.Reply.List.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension MailchimpContracts1.Automations.Emails.Queue.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Queue: Hashable, Sendable, JSON.Coded {
        public var emailAddress: String
        @Named("_links")
        public var links: [[MailchimpContracts1.Automations.Emails.Queue.Reply.List.Queue.Links]]?
        public var emailId: String?
        public var id: String?
        public var listId: String?
        public var nextSend: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var workflowId: String?

        public init(
            emailAddress: String,
            links: [[MailchimpContracts1.Automations.Emails.Queue.Reply.List.Queue.Links]]? = nil,
            emailId: String? = nil,
            id: String? = nil,
            listId: String? = nil,
            nextSend: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            workflowId: String? = nil
        ) {
            self.emailAddress = emailAddress
            self.links = links
            self.emailId = emailId
            self.id = id
            self.listId = listId
            self.nextSend = nextSend
            self.workflowId = workflowId
        }
    }
}
