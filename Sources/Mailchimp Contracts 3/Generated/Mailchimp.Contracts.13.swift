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
    public struct Goals: Goals.Interface, Sendable {
        public protocol Interface {
            func list(
                listId: String,
                subscriberHash: String,
                _ query: MailchimpContracts3.Lists.Members.Goals.Request.ListQuery
            ) async throws(Mailchimp.Failure) -> MailchimpContracts3.Lists.Members.Goals.Reply.List
        }
    }
}

extension MailchimpContracts3.Lists.Members.Goals: HTTP.Interface {}

extension MailchimpContracts3.Lists.Members.Goals.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/lists"
        \.listId
        "members"
        \.subscriberHash
        "goals"
        HTTP.Query.form(MailchimpContracts3.Lists.Members.Goals.Request.ListQuery.self)
    }
}

extension MailchimpContracts3.Lists.Members.Goals {
    public enum Request {}
}

extension MailchimpContracts3.Lists.Members.Goals.Request {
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

extension MailchimpContracts3.Lists.Members.Goals {
    public enum Reply {}
}

extension MailchimpContracts3.Lists.Members.Goals.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts3.Lists.Members.Goals.Reply.List.Links]?
        public var emailId: String?
        public var goals: [MailchimpContracts3.Lists.Members.Goals.Reply.List.Goals]?
        public var listId: String?
        public var totalItems: Int64?

        public init(
            links: [MailchimpContracts3.Lists.Members.Goals.Reply.List.Links]? = nil,
            emailId: String? = nil,
            goals: [MailchimpContracts3.Lists.Members.Goals.Reply.List.Goals]? = nil,
            listId: String? = nil,
            totalItems: Int64? = nil
        ) {
            self.links = links
            self.emailId = emailId
            self.goals = goals
            self.listId = listId
            self.totalItems = totalItems
        }
    }
}

extension MailchimpContracts3.Lists.Members.Goals.Reply.List.Links.Method {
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

extension MailchimpContracts3.Lists.Members.Goals.Reply.List.Links {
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

extension MailchimpContracts3.Lists.Members.Goals.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts3.Lists.Members.Goals.Reply.List.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts3.Lists.Members.Goals.Reply.List.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension MailchimpContracts3.Lists.Members.Goals.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Goals: Hashable, Sendable, JSON.Coded {
        public var data: String?
        public var event: String?
        public var goalId: Int64?
        public var lastVisitedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(data: String? = nil, event: String? = nil, goalId: Int64? = nil, lastVisitedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.data = data
            self.event = event
            self.goalId = goalId
            self.lastVisitedAt = lastVisitedAt
        }
    }
}
