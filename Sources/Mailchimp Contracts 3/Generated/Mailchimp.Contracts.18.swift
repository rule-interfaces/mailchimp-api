public import Coder
import Coder_Macros
public import Email
import Email_Form
import Email_JSON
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

extension MailchimpContracts3.Lists.Segments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Members: Members.Interface, Sendable {
        public protocol Interface {
            func list(
                listId: String,
                segmentId: String,
                _ query: MailchimpContracts3.Lists.Segments.Members.Request.ListQuery
            ) async throws(Mailchimp.Failure) -> MailchimpContracts3.Lists.Segments.Members.Reply.List
            func create(listId: String, segmentId: String, _ request: MailchimpContracts3.Lists.Segments.Members.Request.Create) async throws(Mailchimp.Failure) -> Mailchimp.ListsSegmentsMembers
            func delete(listId: String, segmentId: String, subscriberHash: String) async throws(Mailchimp.Failure)
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Members: HTTP.Interface {}

extension MailchimpContracts3.Lists.Segments.Members.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/lists"
        \.listId
        "segments"
        \.segmentId
        "members"
        HTTP.Query.form(MailchimpContracts3.Lists.Segments.Members.Request.ListQuery.self)
    }
}

extension MailchimpContracts3.Lists.Segments.Members.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "3.0/lists"
        \.listId
        "segments"
        \.segmentId
        "members"
        HTTP.Body.json(MailchimpContracts3.Lists.Segments.Members.Request.Create.self)
    }
}

extension MailchimpContracts3.Lists.Segments.Members.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "3.0/lists"
        \.listId
        "segments"
        \.segmentId
        "members"
        \.subscriberHash
    }
}

extension MailchimpContracts3.Lists.Segments.Members {
    public enum Request {}
}

extension MailchimpContracts3.Lists.Segments.Members.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: Mailchimp.Joined<String>?
        public var excludeFields: Mailchimp.Joined<String>?
        public var count: Int64?
        public var offset: Int64?
        public var includeCleaned: Bool?
        public var includeTransactional: Bool?
        public var includeUnsubscribed: Bool?

        public init(
            fields: Mailchimp.Joined<String>? = nil,
            excludeFields: Mailchimp.Joined<String>? = nil,
            count: Int64? = nil,
            offset: Int64? = nil,
            includeCleaned: Bool? = nil,
            includeTransactional: Bool? = nil,
            includeUnsubscribed: Bool? = nil
        ) {
            self.fields = fields
            self.excludeFields = excludeFields
            self.count = count
            self.offset = offset
            self.includeCleaned = includeCleaned
            self.includeTransactional = includeTransactional
            self.includeUnsubscribed = includeUnsubscribed
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var emailAddress: Coder::Coder.Text<Email::Email.Address>

        public init(emailAddress: Coder::Coder.Text<Email::Email.Address>) {
            self.emailAddress = emailAddress
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Members {
    public enum Reply {}
}

extension MailchimpContracts3.Lists.Segments.Members.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts3.Lists.Segments.Members.Reply.List.Links]?
        public var members: [Mailchimp.ListsSegmentsMembers]?
        public var totalItems: Int64?

        public init(links: [MailchimpContracts3.Lists.Segments.Members.Reply.List.Links]? = nil, members: [Mailchimp.ListsSegmentsMembers]? = nil, totalItems: Int64? = nil) {
            self.links = links
            self.members = members
            self.totalItems = totalItems
        }
    }
}

extension MailchimpContracts3.Lists.Segments.Members.Reply.List.Links.Method {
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

extension MailchimpContracts3.Lists.Segments.Members.Reply.List.Links {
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

extension MailchimpContracts3.Lists.Segments.Members.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts3.Lists.Segments.Members.Reply.List.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts3.Lists.Segments.Members.Reply.List.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}
