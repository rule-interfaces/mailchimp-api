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

extension MailchimpContracts3.Lists.Members {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ActivityFeed: ActivityFeed.Interface, Sendable {
        public protocol Interface {
            func list(
                listId: String,
                subscriberHash: String,
                _ query: MailchimpContracts3.Lists.Members.ActivityFeed.Request.ListQuery
            ) async throws(Mailchimp.Failure) -> MailchimpContracts3.Lists.Members.ActivityFeed.Reply.List
        }
    }
}

extension MailchimpContracts3.Lists.Members.ActivityFeed: HTTP.Interface {}

extension MailchimpContracts3.Lists.Members.ActivityFeed.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/lists"
        \.listId
        "members"
        \.subscriberHash
        "activity-feed"
        HTTP.Query.form(MailchimpContracts3.Lists.Members.ActivityFeed.Request.ListQuery.self)
    }
}

extension MailchimpContracts3.Lists.Members.ActivityFeed {
    public enum Request {}
}

extension MailchimpContracts3.Lists.Members.ActivityFeed.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: Mailchimp.Joined<String>?
        public var excludeFields: Mailchimp.Joined<String>?
        public var count: Int64?
        public var offset: Int64?
        public var activityFilters: Mailchimp.Joined<MailchimpContracts3.Lists.Members.ActivityFeed.Request.ListQuery.ActivityFilters>?

        public init(
            fields: Mailchimp.Joined<String>? = nil,
            excludeFields: Mailchimp.Joined<String>? = nil,
            count: Int64? = nil,
            offset: Int64? = nil,
            activityFilters: Mailchimp.Joined<MailchimpContracts3.Lists.Members.ActivityFeed.Request.ListQuery.ActivityFilters>? = nil
        ) {
            self.fields = fields
            self.excludeFields = excludeFields
            self.count = count
            self.offset = offset
            self.activityFilters = activityFilters
        }
    }
}

extension MailchimpContracts3.Lists.Members.ActivityFeed {
    public enum Reply {}
}

extension MailchimpContracts3.Lists.Members.ActivityFeed.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts3.Lists.Members.ActivityFeed.Reply.List.Links]?
        public var activity: [JSON]?
        public var emailId: String?
        public var listId: String?

        public init(links: [MailchimpContracts3.Lists.Members.ActivityFeed.Reply.List.Links]? = nil, activity: [JSON]? = nil, emailId: String? = nil, listId: String? = nil) {
            self.links = links
            self.activity = activity
            self.emailId = emailId
            self.listId = listId
        }
    }
}

extension MailchimpContracts3.Lists.Members.ActivityFeed.Request.ListQuery.ActivityFilters {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.Members.ActivityFeed.Request.ListQuery {
    public enum ActivityFilters: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case bounce
        case click
        case conversation
        case ecommerceSignup = "ecommerce_signup"
        case event
        case webEngagement = "web_engagement"
        case genericSignup = "generic_signup"
        case landingPageSignup = "landing_page_signup"
        case marketingPermission = "marketing_permission"
        case note
        case open
        case order
        case postcardSent = "postcard_sent"
        case sent
        case signup
        case squatterSignup = "squatter_signup"
        case unsub
        case websiteSignup = "website_signup"
        case surveyResponse = "survey_response"
        case smsBulkSent = "sms_bulk_sent"
        case inboxThread = "inbox_thread"
        case qboPaymentLink = "qbo_payment_link"
        case videoCallTranscripts = "video_call_transcripts"
        case whatsappBulkSent = "whatsapp_bulk_sent"
        case whatsappDelivered = "whatsapp_delivered"
    }
}

extension MailchimpContracts3.Lists.Members.ActivityFeed.Reply.List.Links.Method {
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

extension MailchimpContracts3.Lists.Members.ActivityFeed.Reply.List.Links {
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

extension MailchimpContracts3.Lists.Members.ActivityFeed.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts3.Lists.Members.ActivityFeed.Reply.List.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(
            href: String? = nil,
            method: MailchimpContracts3.Lists.Members.ActivityFeed.Reply.List.Links.Method? = nil,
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
