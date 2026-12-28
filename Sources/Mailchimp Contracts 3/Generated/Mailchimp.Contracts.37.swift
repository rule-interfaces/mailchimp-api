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

extension MailchimpContracts3.Reporting {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Surveys: Surveys.Interface, Sendable {
        public protocol Interface {
            var questions: MailchimpContracts3.Reporting.Surveys.Questions { get }
            var responses: MailchimpContracts3.Reporting.Surveys.Responses { get }
            func list(_ query: MailchimpContracts3.Reporting.Surveys.Request.ListQuery) async throws(Mailchimp.Failure) -> MailchimpContracts3.Reporting.Surveys.Reply.List
            func get(surveyId: String, _ query: MailchimpContracts3.Reporting.Surveys.Request.GetQuery) async throws(Mailchimp.Failure) -> MailchimpContracts3.Reporting.Surveys.Reply.Get
        }
    }
}

extension MailchimpContracts3.Reporting.Surveys: HTTP.Interface {}

extension MailchimpContracts3.Reporting.Surveys.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/reporting/surveys"
        HTTP.Query.form(MailchimpContracts3.Reporting.Surveys.Request.ListQuery.self)
    }
}

extension MailchimpContracts3.Reporting.Surveys.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/reporting/surveys"
        \.surveyId
        HTTP.Query.form(MailchimpContracts3.Reporting.Surveys.Request.GetQuery.self)
    }
}

extension MailchimpContracts3.Reporting.Surveys {
    public enum Request {}
}

extension MailchimpContracts3.Reporting.Surveys.Request {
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

extension MailchimpContracts3.Reporting.Surveys.Request {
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

extension MailchimpContracts3.Reporting.Surveys {
    public enum Reply {}
}

extension MailchimpContracts3.Reporting.Surveys.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts3.Reporting.Surveys.Reply.List.Links]?
        public var surveys: [MailchimpContracts3.Reporting.Surveys.Reply.List.Surveys]?
        public var totalItems: Int64?

        public init(links: [MailchimpContracts3.Reporting.Surveys.Reply.List.Links]? = nil, surveys: [MailchimpContracts3.Reporting.Surveys.Reply.List.Surveys]? = nil, totalItems: Int64? = nil) {
            self.links = links
            self.surveys = surveys
            self.totalItems = totalItems
        }
    }
}

extension MailchimpContracts3.Reporting.Surveys.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var listId: String?
        public var listName: String?
        public var publishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var status: MailchimpContracts3.Reporting.Surveys.Reply.Get.Status?
        public var title: String?
        public var totalResponses: Int64?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: String?
        public var webId: Int64?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            listId: String? = nil,
            listName: String? = nil,
            publishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            status: MailchimpContracts3.Reporting.Surveys.Reply.Get.Status? = nil,
            title: String? = nil,
            totalResponses: Int64? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: String? = nil,
            webId: Int64? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.listId = listId
            self.listName = listName
            self.publishedAt = publishedAt
            self.status = status
            self.title = title
            self.totalResponses = totalResponses
            self.updatedAt = updatedAt
            self.url = url
            self.webId = webId
        }
    }
}

extension MailchimpContracts3.Reporting.Surveys.Reply.List.Links.Method {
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

extension MailchimpContracts3.Reporting.Surveys.Reply.List.Links {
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

extension MailchimpContracts3.Reporting.Surveys.Reply.List.Surveys.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "published": .published
            case "unpublished": .unpublished
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .published: "published"
        case .unpublished: "unpublished"
        case .other(let value): value
        }
    }
}

extension MailchimpContracts3.Reporting.Surveys.Reply.List.Surveys {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case published
        case unpublished
        case other(String)
    }
}

extension MailchimpContracts3.Reporting.Surveys.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts3.Reporting.Surveys.Reply.List.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts3.Reporting.Surveys.Reply.List.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension MailchimpContracts3.Reporting.Surveys.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Surveys: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var listId: String?
        public var listName: String?
        public var publishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var status: MailchimpContracts3.Reporting.Surveys.Reply.List.Surveys.Status?
        public var title: String?
        public var totalResponses: Int64?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: String?
        public var webId: Int64?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            listId: String? = nil,
            listName: String? = nil,
            publishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            status: MailchimpContracts3.Reporting.Surveys.Reply.List.Surveys.Status? = nil,
            title: String? = nil,
            totalResponses: Int64? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: String? = nil,
            webId: Int64? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.listId = listId
            self.listName = listName
            self.publishedAt = publishedAt
            self.status = status
            self.title = title
            self.totalResponses = totalResponses
            self.updatedAt = updatedAt
            self.url = url
            self.webId = webId
        }
    }
}

extension MailchimpContracts3.Reporting.Surveys.Reply.Get.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "published": .published
            case "unpublished": .unpublished
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .published: "published"
        case .unpublished: "unpublished"
        case .other(let value): value
        }
    }
}

extension MailchimpContracts3.Reporting.Surveys.Reply.Get {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case published
        case unpublished
        case other(String)
    }
}
