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

extension MailchimpContracts4.Templates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DefaultContent: DefaultContent.Interface, Sendable {
        public protocol Interface {
            func get(
                templateId: String,
                _ query: MailchimpContracts4.Templates.DefaultContent.Request.GetQuery
            ) async throws(Mailchimp.Failure) -> MailchimpContracts4.Templates.DefaultContent.Reply.Get
        }
    }
}

extension MailchimpContracts4.Templates.DefaultContent: HTTP.Interface {}

extension MailchimpContracts4.Templates.DefaultContent.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/templates"
        \.templateId
        "default-content"
        HTTP.Query.form(MailchimpContracts4.Templates.DefaultContent.Request.GetQuery.self)
    }
}

extension MailchimpContracts4.Templates.DefaultContent {
    public enum Request {}
}

extension MailchimpContracts4.Templates.DefaultContent.Request {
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

extension MailchimpContracts4.Templates.DefaultContent {
    public enum Reply {}
}

extension MailchimpContracts4.Templates.DefaultContent.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts4.Templates.DefaultContent.Reply.Get.Links]?
        public var sections: [String: JSON]?

        public init(links: [MailchimpContracts4.Templates.DefaultContent.Reply.Get.Links]? = nil, sections: [String: JSON]? = nil) {
            self.links = links
            self.sections = sections
        }
    }
}

extension MailchimpContracts4.Templates.DefaultContent.Reply.Get.Links.Method {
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

extension MailchimpContracts4.Templates.DefaultContent.Reply.Get.Links {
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

extension MailchimpContracts4.Templates.DefaultContent.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts4.Templates.DefaultContent.Reply.Get.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts4.Templates.DefaultContent.Reply.Get.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}
