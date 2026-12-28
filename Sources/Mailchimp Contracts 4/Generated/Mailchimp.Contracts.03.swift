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

extension MailchimpContracts4.Reports.ClickDetails {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Members: Members.Interface, Sendable {
        public protocol Interface {
            func list(
                campaignId: String,
                linkId: String,
                _ query: MailchimpContracts4.Reports.ClickDetails.Members.Request.ListQuery
            ) async throws(Mailchimp.Failure) -> MailchimpContracts4.Reports.ClickDetails.Members.Reply.List
            func get(
                campaignId: String,
                linkId: String,
                subscriberHash: String,
                _ query: MailchimpContracts4.Reports.ClickDetails.Members.Request.GetQuery
            ) async throws(Mailchimp.Failure) -> Mailchimp.ClickDetailMember
        }
    }
}

extension MailchimpContracts4.Reports.ClickDetails.Members: HTTP.Interface {}

extension MailchimpContracts4.Reports.ClickDetails.Members.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/reports"
        \.campaignId
        "click-details"
        \.linkId
        "members"
        HTTP.Query.form(MailchimpContracts4.Reports.ClickDetails.Members.Request.ListQuery.self)
    }
}

extension MailchimpContracts4.Reports.ClickDetails.Members.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/reports"
        \.campaignId
        "click-details"
        \.linkId
        "members"
        \.subscriberHash
        HTTP.Query.form(MailchimpContracts4.Reports.ClickDetails.Members.Request.GetQuery.self)
    }
}

extension MailchimpContracts4.Reports.ClickDetails.Members {
    public enum Request {}
}

extension MailchimpContracts4.Reports.ClickDetails.Members.Request {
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

extension MailchimpContracts4.Reports.ClickDetails.Members.Request {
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

extension MailchimpContracts4.Reports.ClickDetails.Members {
    public enum Reply {}
}

extension MailchimpContracts4.Reports.ClickDetails.Members.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts4.Reports.ClickDetails.Members.Reply.List.Links]?
        public var campaignId: String?
        public var members: [Mailchimp.ClickDetailMember]?
        public var totalItems: Int64?

        public init(
            links: [MailchimpContracts4.Reports.ClickDetails.Members.Reply.List.Links]? = nil,
            campaignId: String? = nil,
            members: [Mailchimp.ClickDetailMember]? = nil,
            totalItems: Int64? = nil
        ) {
            self.links = links
            self.campaignId = campaignId
            self.members = members
            self.totalItems = totalItems
        }
    }
}

extension MailchimpContracts4.Reports.ClickDetails.Members.Reply.List.Links.Method {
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

extension MailchimpContracts4.Reports.ClickDetails.Members.Reply.List.Links {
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

extension MailchimpContracts4.Reports.ClickDetails.Members.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts4.Reports.ClickDetails.Members.Reply.List.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(
            href: String? = nil,
            method: MailchimpContracts4.Reports.ClickDetails.Members.Reply.List.Links.Method? = nil,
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
