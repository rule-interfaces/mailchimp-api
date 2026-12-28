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

extension MailchimpContracts1.Campaigns {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SendChecklist: SendChecklist.Interface, Sendable {
        public protocol Interface {
            func get(campaignId: String, _ query: MailchimpContracts1.Campaigns.SendChecklist.Request.GetQuery) async throws(Mailchimp.Failure) -> MailchimpContracts1.Campaigns.SendChecklist.Reply.Get
        }
    }
}

extension MailchimpContracts1.Campaigns.SendChecklist: HTTP.Interface {}

extension MailchimpContracts1.Campaigns.SendChecklist.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/campaigns"
        \.campaignId
        "send-checklist"
        HTTP.Query.form(MailchimpContracts1.Campaigns.SendChecklist.Request.GetQuery.self)
    }
}

extension MailchimpContracts1.Campaigns.SendChecklist {
    public enum Request {}
}

extension MailchimpContracts1.Campaigns.SendChecklist.Request {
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

extension MailchimpContracts1.Campaigns.SendChecklist {
    public enum Reply {}
}

extension MailchimpContracts1.Campaigns.SendChecklist.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts1.Campaigns.SendChecklist.Reply.Get.Links]?
        public var isReady: Bool?
        public var items: [MailchimpContracts1.Campaigns.SendChecklist.Reply.Get.Items]?

        public init(links: [MailchimpContracts1.Campaigns.SendChecklist.Reply.Get.Links]? = nil, isReady: Bool? = nil, items: [MailchimpContracts1.Campaigns.SendChecklist.Reply.Get.Items]? = nil) {
            self.links = links
            self.isReady = isReady
            self.items = items
        }
    }
}

extension MailchimpContracts1.Campaigns.SendChecklist.Reply.Get.Links.Method {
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

extension MailchimpContracts1.Campaigns.SendChecklist.Reply.Get.Links {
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

extension MailchimpContracts1.Campaigns.SendChecklist.Reply.Get.Items.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "success": .success
            case "warning": .warning
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .success: "success"
        case .warning: "warning"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension MailchimpContracts1.Campaigns.SendChecklist.Reply.Get.Items {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case warning
        case error
        case other(String)
    }
}

extension MailchimpContracts1.Campaigns.SendChecklist.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts1.Campaigns.SendChecklist.Reply.Get.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts1.Campaigns.SendChecklist.Reply.Get.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension MailchimpContracts1.Campaigns.SendChecklist.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public var details: String?
        public var heading: String?
        public var id: Int64?
        public var type: MailchimpContracts1.Campaigns.SendChecklist.Reply.Get.Items.TypeValue?

        public init(details: String? = nil, heading: String? = nil, id: Int64? = nil, type: MailchimpContracts1.Campaigns.SendChecklist.Reply.Get.Items.TypeValue? = nil) {
            self.details = details
            self.heading = heading
            self.id = id
            self.type = type
        }
    }
}
