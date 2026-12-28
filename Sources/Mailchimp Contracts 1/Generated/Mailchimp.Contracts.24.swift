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

extension MailchimpContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Automations: Automations.Interface, Sendable {
        public protocol Interface {
            var actions: MailchimpContracts1.Automations.Actions { get }
            var emails: MailchimpContracts1.Automations.Emails { get }
            var removedSubscribers: MailchimpContracts1.Automations.RemovedSubscribers { get }
            func list(_ query: MailchimpContracts1.Automations.Request.ListQuery) async throws(Mailchimp.Failure) -> MailchimpContracts1.Automations.Reply.List
            func create(_ request: MailchimpContracts1.Automations.Request.Create) async throws(Mailchimp.Failure) -> Mailchimp.AutomationWorkflow
            func get(workflowId: String, _ query: MailchimpContracts1.Automations.Request.GetQuery) async throws(Mailchimp.Failure) -> Mailchimp.AutomationWorkflow
        }
    }
}

extension MailchimpContracts1.Automations: HTTP.Interface {}

extension MailchimpContracts1.Automations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/automations"
        HTTP.Query.form(MailchimpContracts1.Automations.Request.ListQuery.self)
    }
}

extension MailchimpContracts1.Automations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "3.0/automations"
        HTTP.Body.json(MailchimpContracts1.Automations.Request.Create.self)
    }
}

extension MailchimpContracts1.Automations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/automations"
        \.workflowId
        HTTP.Query.form(MailchimpContracts1.Automations.Request.GetQuery.self)
    }
}

extension MailchimpContracts1.Automations {
    public enum Request {}
}

extension MailchimpContracts1.Automations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var count: Int64?
        public var offset: Int64?
        public var fields: Mailchimp.Joined<String>?
        public var excludeFields: Mailchimp.Joined<String>?
        public var beforeCreateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sinceCreateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var beforeStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sinceStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var status: MailchimpContracts1.Automations.Request.ListQuery.Status?

        public init(
            count: Int64? = nil,
            offset: Int64? = nil,
            fields: Mailchimp.Joined<String>? = nil,
            excludeFields: Mailchimp.Joined<String>? = nil,
            beforeCreateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sinceCreateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            beforeStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sinceStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            status: MailchimpContracts1.Automations.Request.ListQuery.Status? = nil
        ) {
            self.count = count
            self.offset = offset
            self.fields = fields
            self.excludeFields = excludeFields
            self.beforeCreateTime = beforeCreateTime
            self.sinceCreateTime = sinceCreateTime
            self.beforeStartTime = beforeStartTime
            self.sinceStartTime = sinceStartTime
            self.status = status
        }
    }
}

extension MailchimpContracts1.Automations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var recipients: MailchimpContracts1.Automations.Request.Create.Recipients
        public var triggerSettings: MailchimpContracts1.Automations.Request.Create.TriggerSettings
        public var settings: MailchimpContracts1.Automations.Request.Create.Settings?

        public init(
            recipients: MailchimpContracts1.Automations.Request.Create.Recipients,
            triggerSettings: MailchimpContracts1.Automations.Request.Create.TriggerSettings,
            settings: MailchimpContracts1.Automations.Request.Create.Settings? = nil
        ) {
            self.recipients = recipients
            self.triggerSettings = triggerSettings
            self.settings = settings
        }
    }
}

extension MailchimpContracts1.Automations.Request {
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

extension MailchimpContracts1.Automations {
    public enum Reply {}
}

extension MailchimpContracts1.Automations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts1.Automations.Reply.List.Links]?
        public var automations: [Mailchimp.AutomationWorkflow]?
        public var totalItems: Int64?

        public init(links: [MailchimpContracts1.Automations.Reply.List.Links]? = nil, automations: [Mailchimp.AutomationWorkflow]? = nil, totalItems: Int64? = nil) {
            self.links = links
            self.automations = automations
            self.totalItems = totalItems
        }
    }
}

extension MailchimpContracts1.Automations.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension MailchimpContracts1.Automations.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case save
        case paused
        case sending
    }
}

extension MailchimpContracts1.Automations.Reply.List.Links.Method {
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

extension MailchimpContracts1.Automations.Reply.List.Links {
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

extension MailchimpContracts1.Automations.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts1.Automations.Reply.List.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts1.Automations.Reply.List.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension MailchimpContracts1.Automations.Request.Create.TriggerSettings.WorkflowType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "abandonedBrowse": .abandonedBrowse
            case "abandonedCart": .abandonedCart
            case "emailFollowup": .emailFollowup
            case "singleWelcome": .singleWelcome
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .abandonedBrowse: "abandonedBrowse"
        case .abandonedCart: "abandonedCart"
        case .emailFollowup: "emailFollowup"
        case .singleWelcome: "singleWelcome"
        case .other(let value): value
        }
    }
}

extension MailchimpContracts1.Automations.Request.Create.TriggerSettings {
    public enum WorkflowType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case abandonedBrowse
        case abandonedCart
        case emailFollowup
        case singleWelcome
        case other(String)
    }
}

extension MailchimpContracts1.Automations.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Recipients: Hashable, Sendable, JSON.Coded {
        public var listId: String?
        public var storeId: String?

        public init(listId: String? = nil, storeId: String? = nil) {
            self.listId = listId
            self.storeId = storeId
        }
    }
}

extension MailchimpContracts1.Automations.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        public var fromName: String?
        public var replyTo: String?

        public init(fromName: String? = nil, replyTo: String? = nil) {
            self.fromName = fromName
            self.replyTo = replyTo
        }
    }
}

extension MailchimpContracts1.Automations.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TriggerSettings: Hashable, Sendable, JSON.Coded {
        public var workflowType: MailchimpContracts1.Automations.Request.Create.TriggerSettings.WorkflowType

        public init(workflowType: MailchimpContracts1.Automations.Request.Create.TriggerSettings.WorkflowType) {
            self.workflowType = workflowType
        }
    }
}
