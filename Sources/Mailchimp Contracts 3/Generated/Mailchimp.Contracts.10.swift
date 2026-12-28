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

extension MailchimpContracts3.Lists.Members {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Activity: Activity.Interface, Sendable {
        public protocol Interface {
            func list(
                listId: String,
                subscriberHash: String,
                _ query: MailchimpContracts3.Lists.Members.Activity.Request.ListQuery
            ) async throws(Mailchimp.Failure) -> MailchimpContracts3.Lists.Members.Activity.Reply.List
        }
    }
}

extension MailchimpContracts3.Lists.Members.Activity: HTTP.Interface {}

extension MailchimpContracts3.Lists.Members.Activity.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/lists"
        \.listId
        "members"
        \.subscriberHash
        "activity"
        HTTP.Query.form(MailchimpContracts3.Lists.Members.Activity.Request.ListQuery.self)
    }
}

extension MailchimpContracts3.Lists.Members.Activity {
    public enum Request {}
}

extension MailchimpContracts3.Lists.Members.Activity.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: Mailchimp.Joined<String>?
        public var excludeFields: Mailchimp.Joined<String>?
        public var action: Mailchimp.Joined<MailchimpContracts3.Lists.Members.Activity.Request.ListQuery.Action>?

        public init(
            fields: Mailchimp.Joined<String>? = nil,
            excludeFields: Mailchimp.Joined<String>? = nil,
            action: Mailchimp.Joined<MailchimpContracts3.Lists.Members.Activity.Request.ListQuery.Action>? = nil
        ) {
            self.fields = fields
            self.excludeFields = excludeFields
            self.action = action
        }
    }
}

extension MailchimpContracts3.Lists.Members.Activity {
    public enum Reply {}
}

extension MailchimpContracts3.Lists.Members.Activity.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts3.Lists.Members.Activity.Reply.List.Links]?
        public var activity: [MailchimpContracts3.Lists.Members.Activity.Reply.List.Activity]?
        public var contactId: String?
        public var emailId: String?
        public var listId: String?
        public var totalItems: Int64?

        public init(
            links: [MailchimpContracts3.Lists.Members.Activity.Reply.List.Links]? = nil,
            activity: [MailchimpContracts3.Lists.Members.Activity.Reply.List.Activity]? = nil,
            contactId: String? = nil,
            emailId: String? = nil,
            listId: String? = nil,
            totalItems: Int64? = nil
        ) {
            self.links = links
            self.activity = activity
            self.contactId = contactId
            self.emailId = emailId
            self.listId = listId
            self.totalItems = totalItems
        }
    }
}

extension MailchimpContracts3.Lists.Members.Activity.Request.ListQuery.Action {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Members.Activity.Request.ListQuery {
    public enum Action: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case abuse
        case bounce
        case click
        case open
        case sent
        case unsub
        case ecomm
    }
}

extension MailchimpContracts3.Lists.Members.Activity.Reply.List.Links.Method {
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

extension MailchimpContracts3.Lists.Members.Activity.Reply.List.Links {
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

extension MailchimpContracts3.Lists.Members.Activity.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts3.Lists.Members.Activity.Reply.List.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts3.Lists.Members.Activity.Reply.List.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension MailchimpContracts3.Lists.Members.Activity.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Activity: Hashable, Sendable, JSON.Coded {
        public var action: String?
        public var campaignId: String?
        public var parentCampaign: String?
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var title: String?
        public var type: String?
        public var url: String?

        public init(
            action: String? = nil,
            campaignId: String? = nil,
            parentCampaign: String? = nil,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            title: String? = nil,
            type: String? = nil,
            url: String? = nil
        ) {
            self.action = action
            self.campaignId = campaignId
            self.parentCampaign = parentCampaign
            self.timestamp = timestamp
            self.title = title
            self.type = type
            self.url = url
        }
    }
}
