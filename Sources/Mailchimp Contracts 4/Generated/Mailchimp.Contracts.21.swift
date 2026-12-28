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

extension MailchimpContracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SmsCampaigns: SmsCampaigns.Interface, Sendable {
        public protocol Interface {
            var actions: MailchimpContracts4.SmsCampaigns.Actions { get }
            var content: MailchimpContracts4.SmsCampaigns.Content { get }
            func list(_ query: MailchimpContracts4.SmsCampaigns.Request.ListQuery) async throws(Mailchimp.Failure) -> MailchimpContracts4.SmsCampaigns.Reply.List
            func create(_ request: MailchimpContracts4.SmsCampaigns.Request.Create) async throws(Mailchimp.Failure) -> Mailchimp.SmsCampaign
            func get(smsCampaignId: String, _ query: MailchimpContracts4.SmsCampaigns.Request.GetQuery) async throws(Mailchimp.Failure) -> Mailchimp.SmsCampaign
            func update(smsCampaignId: String, _ request: MailchimpContracts4.SmsCampaigns.Request.Update) async throws(Mailchimp.Failure) -> Mailchimp.SmsCampaign
            func delete(smsCampaignId: String) async throws(Mailchimp.Failure)
        }
    }
}

extension MailchimpContracts4.SmsCampaigns: HTTP.Interface {}

extension MailchimpContracts4.SmsCampaigns.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/sms-campaigns"
        HTTP.Query.form(MailchimpContracts4.SmsCampaigns.Request.ListQuery.self)
    }
}

extension MailchimpContracts4.SmsCampaigns.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "3.0/sms-campaigns"
        HTTP.Body.json(MailchimpContracts4.SmsCampaigns.Request.Create.self)
    }
}

extension MailchimpContracts4.SmsCampaigns.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/sms-campaigns"
        \.smsCampaignId
        HTTP.Query.form(MailchimpContracts4.SmsCampaigns.Request.GetQuery.self)
    }
}

extension MailchimpContracts4.SmsCampaigns.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "3.0/sms-campaigns"
        \.smsCampaignId
        HTTP.Body.json(MailchimpContracts4.SmsCampaigns.Request.Update.self)
    }
}

extension MailchimpContracts4.SmsCampaigns.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "3.0/sms-campaigns"
        \.smsCampaignId
    }
}

extension MailchimpContracts4.SmsCampaigns {
    public enum Request {}
}

extension MailchimpContracts4.SmsCampaigns.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: Mailchimp.Joined<String>?
        public var excludeFields: Mailchimp.Joined<String>?
        public var count: Int64?
        public var offset: Int64?

        public init(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil, count: Int64? = nil, offset: Int64? = nil) {
            self.fields = fields
            self.excludeFields = excludeFields
            self.count = count
            self.offset = offset
        }
    }
}

extension MailchimpContracts4.SmsCampaigns.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var listId: Int64
        public var folderId: String?
        public var segments: [Int64]?
        public var excludedSegments: [Int64]?

        public init(name: String, listId: Int64, folderId: String? = nil, segments: [Int64]? = nil, excludedSegments: [Int64]? = nil) {
            self.name = name
            self.listId = listId
            self.folderId = folderId
            self.segments = segments
            self.excludedSegments = excludedSegments
        }
    }
}

extension MailchimpContracts4.SmsCampaigns.Request {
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

extension MailchimpContracts4.SmsCampaigns.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var folderId: String?
        public var segments: [Int64]?
        public var excludedSegments: [Int64]?

        public init(name: String? = nil, folderId: String? = nil, segments: [Int64]? = nil, excludedSegments: [Int64]? = nil) {
            self.name = name
            self.folderId = folderId
            self.segments = segments
            self.excludedSegments = excludedSegments
        }
    }
}

extension MailchimpContracts4.SmsCampaigns {
    public enum Reply {}
}

extension MailchimpContracts4.SmsCampaigns.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var smsCampaigns: [Mailchimp.SmsCampaign]?
        public var totalItems: Int64?
        @Named("_links")
        public var links: [MailchimpContracts4.SmsCampaigns.Reply.List.Links]?

        public init(smsCampaigns: [Mailchimp.SmsCampaign]? = nil, totalItems: Int64? = nil, links: [MailchimpContracts4.SmsCampaigns.Reply.List.Links]? = nil) {
            self.smsCampaigns = smsCampaigns
            self.totalItems = totalItems
            self.links = links
        }
    }
}

extension MailchimpContracts4.SmsCampaigns.Reply.List.Links.Method {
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

extension MailchimpContracts4.SmsCampaigns.Reply.List.Links {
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

extension MailchimpContracts4.SmsCampaigns.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts4.SmsCampaigns.Reply.List.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts4.SmsCampaigns.Reply.List.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}
