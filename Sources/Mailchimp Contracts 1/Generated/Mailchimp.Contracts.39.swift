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

extension MailchimpContracts1.Campaigns {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Feedback: Feedback.Interface, Sendable {
        public protocol Interface {
            func list(campaignId: String, _ query: MailchimpContracts1.Campaigns.Feedback.Request.ListQuery) async throws(Mailchimp.Failure) -> MailchimpContracts1.Campaigns.Feedback.Reply.List
            func create(campaignId: String, _ request: MailchimpContracts1.Campaigns.Feedback.Request.Create) async throws(Mailchimp.Failure) -> MailchimpContracts1.Campaigns.Feedback.Reply.Create
            func get(campaignId: String, feedbackId: String, _ query: MailchimpContracts1.Campaigns.Feedback.Request.GetQuery) async throws(Mailchimp.Failure) -> Mailchimp.CampaignFeedback
            func update(campaignId: String, feedbackId: String, _ request: MailchimpContracts1.Campaigns.Feedback.Request.Update) async throws(Mailchimp.Failure) -> Mailchimp.CampaignFeedback
            func delete(campaignId: String, feedbackId: String) async throws(Mailchimp.Failure)
        }
    }
}

extension MailchimpContracts1.Campaigns.Feedback: HTTP.Interface {}

extension MailchimpContracts1.Campaigns.Feedback.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/campaigns"
        \.campaignId
        "feedback"
        HTTP.Query.form(MailchimpContracts1.Campaigns.Feedback.Request.ListQuery.self)
    }
}

extension MailchimpContracts1.Campaigns.Feedback.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "3.0/campaigns"
        \.campaignId
        "feedback"
        HTTP.Body.json(MailchimpContracts1.Campaigns.Feedback.Request.Create.self)
    }
}

extension MailchimpContracts1.Campaigns.Feedback.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/campaigns"
        \.campaignId
        "feedback"
        \.feedbackId
        HTTP.Query.form(MailchimpContracts1.Campaigns.Feedback.Request.GetQuery.self)
    }
}

extension MailchimpContracts1.Campaigns.Feedback.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "3.0/campaigns"
        \.campaignId
        "feedback"
        \.feedbackId
        HTTP.Body.json(MailchimpContracts1.Campaigns.Feedback.Request.Update.self)
    }
}

extension MailchimpContracts1.Campaigns.Feedback.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "3.0/campaigns"
        \.campaignId
        "feedback"
        \.feedbackId
    }
}

extension MailchimpContracts1.Campaigns.Feedback {
    public enum Request {}
}

extension MailchimpContracts1.Campaigns.Feedback.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: Mailchimp.Joined<String>?
        public var excludeFields: Mailchimp.Joined<String>?

        public init(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) {
            self.fields = fields
            self.excludeFields = excludeFields
        }
    }
}

extension MailchimpContracts1.Campaigns.Feedback.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var blockId: Int64?
        public var isComplete: Bool?

        public init(message: String, blockId: Int64? = nil, isComplete: Bool? = nil) {
            self.message = message
            self.blockId = blockId
            self.isComplete = isComplete
        }
    }
}

extension MailchimpContracts1.Campaigns.Feedback.Request {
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

extension MailchimpContracts1.Campaigns.Feedback.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var blockId: Int64?
        public var isComplete: Bool?
        public var message: String?

        public init(blockId: Int64? = nil, isComplete: Bool? = nil, message: String? = nil) {
            self.blockId = blockId
            self.isComplete = isComplete
            self.message = message
        }
    }
}

extension MailchimpContracts1.Campaigns.Feedback {
    public enum Reply {}
}

extension MailchimpContracts1.Campaigns.Feedback.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts1.Campaigns.Feedback.Reply.List.Links]?
        public var campaignId: String?
        public var feedback: [MailchimpContracts1.Campaigns.Feedback.Reply.List.Feedback]?
        public var totalItems: Int64?

        public init(
            links: [MailchimpContracts1.Campaigns.Feedback.Reply.List.Links]? = nil,
            campaignId: String? = nil,
            feedback: [MailchimpContracts1.Campaigns.Feedback.Reply.List.Feedback]? = nil,
            totalItems: Int64? = nil
        ) {
            self.links = links
            self.campaignId = campaignId
            self.feedback = feedback
            self.totalItems = totalItems
        }
    }
}

extension MailchimpContracts1.Campaigns.Feedback.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var blockId: Int64?
        public var isComplete: Bool?

        public init(message: String, blockId: Int64? = nil, isComplete: Bool? = nil) {
            self.message = message
            self.blockId = blockId
            self.isComplete = isComplete
        }
    }
}

extension MailchimpContracts1.Campaigns.Feedback.Reply.List.Links.Method {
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

extension MailchimpContracts1.Campaigns.Feedback.Reply.List.Links {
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

extension MailchimpContracts1.Campaigns.Feedback.Reply.List.Feedback.Links.Method {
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

extension MailchimpContracts1.Campaigns.Feedback.Reply.List.Feedback.Links {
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

extension MailchimpContracts1.Campaigns.Feedback.Reply.List.Feedback.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api": .api
            case "email": .email
            case "sms": .sms
            case "web": .web
            case "ios": .ios
            case "android": .android
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .api: "api"
        case .email: "email"
        case .sms: "sms"
        case .web: "web"
        case .ios: "ios"
        case .android: "android"
        case .other(let value): value
        }
    }
}

extension MailchimpContracts1.Campaigns.Feedback.Reply.List.Feedback {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts1.Campaigns.Feedback.Reply.List.Feedback.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(
            href: String? = nil,
            method: MailchimpContracts1.Campaigns.Feedback.Reply.List.Feedback.Links.Method? = nil,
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

extension MailchimpContracts1.Campaigns.Feedback.Reply.List.Feedback {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case api
        case email
        case sms
        case web
        case ios
        case android
        case other(String)
    }
}

extension MailchimpContracts1.Campaigns.Feedback.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts1.Campaigns.Feedback.Reply.List.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts1.Campaigns.Feedback.Reply.List.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension MailchimpContracts1.Campaigns.Feedback.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Feedback: Hashable, Sendable, JSON.Coded {
        public var message: String
        @Named("_links")
        public var links: [MailchimpContracts1.Campaigns.Feedback.Reply.List.Feedback.Links]?
        public var blockId: Int64?
        public var campaignId: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdBy: String?
        public var feedbackId: Int64?
        public var isComplete: Bool?
        public var parentId: Int64?
        public var source: MailchimpContracts1.Campaigns.Feedback.Reply.List.Feedback.Source?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            message: String,
            links: [MailchimpContracts1.Campaigns.Feedback.Reply.List.Feedback.Links]? = nil,
            blockId: Int64? = nil,
            campaignId: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBy: String? = nil,
            feedbackId: Int64? = nil,
            isComplete: Bool? = nil,
            parentId: Int64? = nil,
            source: MailchimpContracts1.Campaigns.Feedback.Reply.List.Feedback.Source? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.message = message
            self.links = links
            self.blockId = blockId
            self.campaignId = campaignId
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.feedbackId = feedbackId
            self.isComplete = isComplete
            self.parentId = parentId
            self.source = source
            self.updatedAt = updatedAt
        }
    }
}
