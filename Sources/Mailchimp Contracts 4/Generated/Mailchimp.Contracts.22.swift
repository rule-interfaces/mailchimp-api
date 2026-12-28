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
public import Mailchimp_Types_2

extension MailchimpContracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SearchMembers: SearchMembers.Interface, Sendable {
        public protocol Interface {
            func get(_ query: MailchimpContracts4.SearchMembers.Request.GetQuery) async throws(Mailchimp.Failure) -> MailchimpContracts4.SearchMembers.Reply.Get
        }
    }
}

extension MailchimpContracts4.SearchMembers: HTTP.Interface {}

extension MailchimpContracts4.SearchMembers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/search-members"
        HTTP.Query.form(MailchimpContracts4.SearchMembers.Request.GetQuery.self)
    }
}

extension MailchimpContracts4.SearchMembers {
    public enum Request {}
}

extension MailchimpContracts4.SearchMembers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var query: String
        public var fields: Mailchimp.Joined<String>?
        public var excludeFields: Mailchimp.Joined<String>?
        public var listId: String?

        public init(query: String, fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil, listId: String? = nil) {
            self.query = query
            self.fields = fields
            self.excludeFields = excludeFields
            self.listId = listId
        }
    }
}

extension MailchimpContracts4.SearchMembers {
    public enum Reply {}
}

extension MailchimpContracts4.SearchMembers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts4.SearchMembers.Reply.Get.Links]?
        public var exactMatches: MailchimpContracts4.SearchMembers.Reply.Get.ExactMatches?
        public var fullSearch: MailchimpContracts4.SearchMembers.Reply.Get.FullSearch?

        public init(
            links: [MailchimpContracts4.SearchMembers.Reply.Get.Links]? = nil,
            exactMatches: MailchimpContracts4.SearchMembers.Reply.Get.ExactMatches? = nil,
            fullSearch: MailchimpContracts4.SearchMembers.Reply.Get.FullSearch? = nil
        ) {
            self.links = links
            self.exactMatches = exactMatches
            self.fullSearch = fullSearch
        }
    }
}

extension MailchimpContracts4.SearchMembers.Reply.Get.Links.Method {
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

extension MailchimpContracts4.SearchMembers.Reply.Get.Links {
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

extension MailchimpContracts4.SearchMembers.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts4.SearchMembers.Reply.Get.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts4.SearchMembers.Reply.Get.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension MailchimpContracts4.SearchMembers.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExactMatches: Hashable, Sendable, JSON.Coded {
        public var members: [Mailchimp.ListMembers]?
        public var totalItems: Int64?

        public init(members: [Mailchimp.ListMembers]? = nil, totalItems: Int64? = nil) {
            self.members = members
            self.totalItems = totalItems
        }
    }
}

extension MailchimpContracts4.SearchMembers.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FullSearch: Hashable, Sendable, JSON.Coded {
        public var members: [Mailchimp.ListMembers]?
        public var totalItems: Int64?

        public init(members: [Mailchimp.ListMembers]? = nil, totalItems: Int64? = nil) {
            self.members = members
            self.totalItems = totalItems
        }
    }
}
