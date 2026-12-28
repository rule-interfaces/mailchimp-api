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

extension MailchimpContracts4.Reports {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Advice: Advice.Interface, Sendable {
        public protocol Interface {
            func list(campaignId: String, _ query: MailchimpContracts4.Reports.Advice.Request.ListQuery) async throws(Mailchimp.Failure) -> MailchimpContracts4.Reports.Advice.Reply.List
        }
    }
}

extension MailchimpContracts4.Reports.Advice: HTTP.Interface {}

extension MailchimpContracts4.Reports.Advice.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/reports"
        \.campaignId
        "advice"
        HTTP.Query.form(MailchimpContracts4.Reports.Advice.Request.ListQuery.self)
    }
}

extension MailchimpContracts4.Reports.Advice {
    public enum Request {}
}

extension MailchimpContracts4.Reports.Advice.Request {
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

extension MailchimpContracts4.Reports.Advice {
    public enum Reply {}
}

extension MailchimpContracts4.Reports.Advice.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts4.Reports.Advice.Reply.List.Links]?
        public var advice: [MailchimpContracts4.Reports.Advice.Reply.List.Advice]?
        public var campaignId: String?
        public var totalItems: Int64?

        public init(
            links: [MailchimpContracts4.Reports.Advice.Reply.List.Links]? = nil,
            advice: [MailchimpContracts4.Reports.Advice.Reply.List.Advice]? = nil,
            campaignId: String? = nil,
            totalItems: Int64? = nil
        ) {
            self.links = links
            self.advice = advice
            self.campaignId = campaignId
            self.totalItems = totalItems
        }
    }
}

extension MailchimpContracts4.Reports.Advice.Reply.List.Links.Method {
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

extension MailchimpContracts4.Reports.Advice.Reply.List.Links {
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

extension MailchimpContracts4.Reports.Advice.Reply.List.Advice.Links.Method {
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

extension MailchimpContracts4.Reports.Advice.Reply.List.Advice.Links {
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

extension MailchimpContracts4.Reports.Advice.Reply.List.Advice.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "negative": .negative
            case "positive": .positive
            case "neutral": .neutral
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .negative: "negative"
        case .positive: "positive"
        case .neutral: "neutral"
        case .other(let value): value
        }
    }
}

extension MailchimpContracts4.Reports.Advice.Reply.List.Advice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts4.Reports.Advice.Reply.List.Advice.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts4.Reports.Advice.Reply.List.Advice.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension MailchimpContracts4.Reports.Advice.Reply.List.Advice {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case negative
        case positive
        case neutral
        case other(String)
    }
}

extension MailchimpContracts4.Reports.Advice.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts4.Reports.Advice.Reply.List.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts4.Reports.Advice.Reply.List.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension MailchimpContracts4.Reports.Advice.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Advice: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts4.Reports.Advice.Reply.List.Advice.Links]?
        public var message: String?
        public var type: MailchimpContracts4.Reports.Advice.Reply.List.Advice.TypeValue?

        public init(links: [MailchimpContracts4.Reports.Advice.Reply.List.Advice.Links]? = nil, message: String? = nil, type: MailchimpContracts4.Reports.Advice.Reply.List.Advice.TypeValue? = nil) {
            self.links = links
            self.message = message
            self.type = type
        }
    }
}
