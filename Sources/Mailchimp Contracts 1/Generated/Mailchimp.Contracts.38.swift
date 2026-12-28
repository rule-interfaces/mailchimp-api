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
public import Mailchimp_Types_1

extension MailchimpContracts1.Campaigns {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Content: Content.Interface, Sendable {
        public protocol Interface {
            func get(campaignId: String, _ query: MailchimpContracts1.Campaigns.Content.Request.GetQuery) async throws(Mailchimp.Failure) -> Mailchimp.CampaignContent
            func replace(campaignId: String, _ request: MailchimpContracts1.Campaigns.Content.Request.Replace) async throws(Mailchimp.Failure) -> Mailchimp.CampaignContent
        }
    }
}

extension MailchimpContracts1.Campaigns.Content: HTTP.Interface {}

extension MailchimpContracts1.Campaigns.Content.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/campaigns"
        \.campaignId
        "content"
        HTTP.Query.form(MailchimpContracts1.Campaigns.Content.Request.GetQuery.self)
    }
}

extension MailchimpContracts1.Campaigns.Content.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "3.0/campaigns"
        \.campaignId
        "content"
        HTTP.Body.json(MailchimpContracts1.Campaigns.Content.Request.Replace.self)
    }
}

extension MailchimpContracts1.Campaigns.Content {
    public enum Request {}
}

extension MailchimpContracts1.Campaigns.Content.Request {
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

extension MailchimpContracts1.Campaigns.Content.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts1.Campaigns.Content.Request.Replace.Links]?
        public var archiveHtml: String?
        public var html: String?
        public var plainText: String?
        public var variateContents: [MailchimpContracts1.Campaigns.Content.Request.Replace.VariateContents]?

        public init(
            links: [MailchimpContracts1.Campaigns.Content.Request.Replace.Links]? = nil,
            archiveHtml: String? = nil,
            html: String? = nil,
            plainText: String? = nil,
            variateContents: [MailchimpContracts1.Campaigns.Content.Request.Replace.VariateContents]? = nil
        ) {
            self.links = links
            self.archiveHtml = archiveHtml
            self.html = html
            self.plainText = plainText
            self.variateContents = variateContents
        }
    }
}

extension MailchimpContracts1.Campaigns.Content.Request.Replace.Links.Method {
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

extension MailchimpContracts1.Campaigns.Content.Request.Replace.Links {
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

extension MailchimpContracts1.Campaigns.Content.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts1.Campaigns.Content.Request.Replace.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts1.Campaigns.Content.Request.Replace.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension MailchimpContracts1.Campaigns.Content.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VariateContents: Hashable, Sendable, JSON.Coded {
        public var contentLabel: String?
        public var html: String?
        public var plainText: String?

        public init(contentLabel: String? = nil, html: String? = nil, plainText: String? = nil) {
            self.contentLabel = contentLabel
            self.html = html
            self.plainText = plainText
        }
    }
}
