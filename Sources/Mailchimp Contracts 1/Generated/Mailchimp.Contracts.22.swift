import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_1

extension MailchimpContracts1.Automations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Emails: Emails.Interface, Sendable {
        public protocol Interface {
            var actions: MailchimpContracts1.Automations.Emails.Actions { get }
            var queue: MailchimpContracts1.Automations.Emails.Queue { get }
            func list(workflowId: String) async throws(Mailchimp.Failure) -> MailchimpContracts1.Automations.Emails.Reply.List
            func get(workflowId: String, workflowEmailId: String) async throws(Mailchimp.Failure) -> Mailchimp.AutomationWorkflowEmail
            func update(
                workflowId: String,
                workflowEmailId: String,
                _ request: MailchimpContracts1.Automations.Emails.Request.Update
            ) async throws(Mailchimp.Failure) -> Mailchimp.AutomationWorkflowEmail
            func delete(workflowId: String, workflowEmailId: String) async throws(Mailchimp.Failure)
        }
    }
}

extension MailchimpContracts1.Automations.Emails: HTTP.Interface {}

extension MailchimpContracts1.Automations.Emails.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/automations"
        \.workflowId
        "emails"
    }
}

extension MailchimpContracts1.Automations.Emails.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/automations"
        \.workflowId
        "emails"
        \.workflowEmailId
    }
}

extension MailchimpContracts1.Automations.Emails.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "3.0/automations"
        \.workflowId
        "emails"
        \.workflowEmailId
        HTTP.Body.json(MailchimpContracts1.Automations.Emails.Request.Update.self)
    }
}

extension MailchimpContracts1.Automations.Emails.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "3.0/automations"
        \.workflowId
        "emails"
        \.workflowEmailId
    }
}

extension MailchimpContracts1.Automations.Emails {
    public enum Request {}
}

extension MailchimpContracts1.Automations.Emails.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var delay: MailchimpContracts1.Automations.Emails.Request.Update.Delay?
        public var settings: MailchimpContracts1.Automations.Emails.Request.Update.Settings?

        public init(delay: MailchimpContracts1.Automations.Emails.Request.Update.Delay? = nil, settings: MailchimpContracts1.Automations.Emails.Request.Update.Settings? = nil) {
            self.delay = delay
            self.settings = settings
        }
    }
}

extension MailchimpContracts1.Automations.Emails {
    public enum Reply {}
}

extension MailchimpContracts1.Automations.Emails.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [[MailchimpContracts1.Automations.Emails.Reply.List.Links]]?
        public var emails: [Mailchimp.AutomationWorkflowEmail]?
        public var totalItems: Int64?

        public init(links: [[MailchimpContracts1.Automations.Emails.Reply.List.Links]]? = nil, emails: [Mailchimp.AutomationWorkflowEmail]? = nil, totalItems: Int64? = nil) {
            self.links = links
            self.emails = emails
            self.totalItems = totalItems
        }
    }
}

extension MailchimpContracts1.Automations.Emails.Reply.List.Links.Method {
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

extension MailchimpContracts1.Automations.Emails.Reply.List.Links {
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

extension MailchimpContracts1.Automations.Emails.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts1.Automations.Emails.Reply.List.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts1.Automations.Emails.Reply.List.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension MailchimpContracts1.Automations.Emails.Request.Update.Delay.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "signup": .signup
            case "ecomm_abandoned_browse": .ecommAbandonedBrowse
            case "ecomm_abandoned_cart": .ecommAbandonedCart
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .signup: "signup"
        case .ecommAbandonedBrowse: "ecomm_abandoned_browse"
        case .ecommAbandonedCart: "ecomm_abandoned_cart"
        case .other(let value): value
        }
    }
}

extension MailchimpContracts1.Automations.Emails.Request.Update.Delay.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "now": .now
            case "day": .day
            case "hour": .hour
            case "week": .week
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .now: "now"
        case .day: "day"
        case .hour: "hour"
        case .week: "week"
        case .other(let value): value
        }
    }
}

extension MailchimpContracts1.Automations.Emails.Request.Update.Delay {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case signup
        case ecommAbandonedBrowse
        case ecommAbandonedCart
        case other(String)
    }
}

extension MailchimpContracts1.Automations.Emails.Request.Update.Delay {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case now
        case day
        case hour
        case week
        case other(String)
    }
}

extension MailchimpContracts1.Automations.Emails.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delay: Hashable, Sendable, JSON.Coded {
        public var action: MailchimpContracts1.Automations.Emails.Request.Update.Delay.Action
        public var amount: Int64?
        public var direction: String?
        public var type: MailchimpContracts1.Automations.Emails.Request.Update.Delay.TypeValue?

        public init(
            action: MailchimpContracts1.Automations.Emails.Request.Update.Delay.Action,
            amount: Int64? = nil,
            direction: String? = nil,
            type: MailchimpContracts1.Automations.Emails.Request.Update.Delay.TypeValue? = nil
        ) {
            self.action = action
            self.amount = amount
            self.direction = direction
            self.type = type
        }
    }
}

extension MailchimpContracts1.Automations.Emails.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        public var fromName: String?
        public var previewText: String?
        public var replyTo: String?
        public var subjectLine: String?
        public var title: String?

        public init(fromName: String? = nil, previewText: String? = nil, replyTo: String? = nil, subjectLine: String? = nil, title: String? = nil) {
            self.fromName = fromName
            self.previewText = previewText
            self.replyTo = replyTo
            self.subjectLine = subjectLine
            self.title = title
        }
    }
}
