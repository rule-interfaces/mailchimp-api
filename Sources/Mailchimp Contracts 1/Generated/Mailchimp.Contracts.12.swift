public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Mailchimp_Publications
public import Mailchimp_Types

extension MailchimpContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Segments: Segments.Interface, Sendable {
        public protocol Interface {
            var snapshots: MailchimpContracts1.Segments.Snapshots { get }
            var count: MailchimpContracts1.Segments.Count { get }
            func list(_ query: MailchimpContracts1.Segments.Request.ListQuery) async throws(Mailchimp.Failure) -> MailchimpContracts1.Segments.Reply.List
            func create(_ request: MailchimpContracts1.Segments.Request.Create) async throws(Mailchimp.Failure) -> MailchimpContracts1.Segments.Reply.Create
            func get(segmentId: String, _ query: MailchimpContracts1.Segments.Request.GetQuery) async throws(Mailchimp.Failure) -> MailchimpContracts1.Segments.Reply.Get
            func update(segmentId: String, _ request: MailchimpContracts1.Segments.Request.Update) async throws(Mailchimp.Failure) -> MailchimpContracts1.Segments.Reply.Update
            func delete(segmentId: String) async throws(Mailchimp.Failure)
        }
    }
}

extension MailchimpContracts1.Segments: HTTP.Interface {}

extension MailchimpContracts1.Segments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/segments"
        HTTP.Query.form(MailchimpContracts1.Segments.Request.ListQuery.self)
    }
}

extension MailchimpContracts1.Segments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "3.0/segments"
        HTTP.Body.json(MailchimpContracts1.Segments.Request.Create.self)
    }
}

extension MailchimpContracts1.Segments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/segments"
        \.segmentId
        HTTP.Query.form(MailchimpContracts1.Segments.Request.GetQuery.self)
    }
}

extension MailchimpContracts1.Segments.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "3.0/segments"
        \.segmentId
        HTTP.Body.json(MailchimpContracts1.Segments.Request.Update.self)
    }
}

extension MailchimpContracts1.Segments.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "3.0/segments"
        \.segmentId
    }
}

extension MailchimpContracts1.Segments {
    public enum Request {}
}

extension MailchimpContracts1.Segments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var listId: String
        public var fields: Mailchimp.Joined<String>?
        public var excludeFields: Mailchimp.Joined<String>?
        public var count: Int64?
        public var cursor: String?
        public var sortField: MailchimpContracts1.Segments.Request.ListQuery.SortField?
        public var sortDir: MailchimpContracts1.Segments.Request.ListQuery.SortDir?

        public init(
            listId: String,
            fields: Mailchimp.Joined<String>? = nil,
            excludeFields: Mailchimp.Joined<String>? = nil,
            count: Int64? = nil,
            cursor: String? = nil,
            sortField: MailchimpContracts1.Segments.Request.ListQuery.SortField? = nil,
            sortDir: MailchimpContracts1.Segments.Request.ListQuery.SortDir? = nil
        ) {
            self.listId = listId
            self.fields = fields
            self.excludeFields = excludeFields
            self.count = count
            self.cursor = cursor
            self.sortField = sortField
            self.sortDir = sortDir
        }
    }
}

extension MailchimpContracts1.Segments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var definition: Mailchimp.SegmentDefinition
        public var listId: String
        public var name: String

        public init(definition: Mailchimp.SegmentDefinition, listId: String, name: String) {
            self.definition = definition
            self.listId = listId
            self.name = name
        }
    }
}

extension MailchimpContracts1.Segments.Request {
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

extension MailchimpContracts1.Segments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var definition: Mailchimp.SegmentDefinition?
        public var name: String?

        public init(definition: Mailchimp.SegmentDefinition? = nil, name: String? = nil) {
            self.definition = definition
            self.name = name
        }
    }
}

extension MailchimpContracts1.Segments {
    public enum Reply {}
}

extension MailchimpContracts1.Segments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts1.Segments.Reply.List.Links]?
        public var nextCursor: String?
        public var segments: [MailchimpContracts1.Segments.Reply.List.Segments]?
        public var totalItems: Int64?

        public init(
            links: [MailchimpContracts1.Segments.Reply.List.Links]? = nil,
            nextCursor: String? = nil,
            segments: [MailchimpContracts1.Segments.Reply.List.Segments]? = nil,
            totalItems: Int64? = nil
        ) {
            self.links = links
            self.nextCursor = nextCursor
            self.segments = segments
            self.totalItems = totalItems
        }
    }
}

extension MailchimpContracts1.Segments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var definition: [String: JSON]?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var listId: String?
        public var readOnly: Bool?
        public var name: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            definition: [String: JSON]? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            listId: String? = nil,
            readOnly: Bool? = nil,
            name: String? = nil
        ) {
            self.createdAt = createdAt
            self.definition = definition
            self.id = id
            self.listId = listId
            self.readOnly = readOnly
            self.name = name
        }
    }
}

extension MailchimpContracts1.Segments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var definition: [String: JSON]?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var listId: String?
        public var readOnly: Bool?
        public var name: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            definition: [String: JSON]? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            listId: String? = nil,
            readOnly: Bool? = nil,
            name: String? = nil
        ) {
            self.createdAt = createdAt
            self.definition = definition
            self.id = id
            self.listId = listId
            self.readOnly = readOnly
            self.name = name
        }
    }
}

extension MailchimpContracts1.Segments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var definition: [String: JSON]?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var listId: String?
        public var readOnly: Bool?
        public var name: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            definition: [String: JSON]? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            listId: String? = nil,
            readOnly: Bool? = nil,
            name: String? = nil
        ) {
            self.createdAt = createdAt
            self.definition = definition
            self.id = id
            self.listId = listId
            self.readOnly = readOnly
            self.name = name
        }
    }
}

extension MailchimpContracts1.Segments.Request.ListQuery.SortField {
    public var description: String { rawValue }
}

extension MailchimpContracts1.Segments.Request.ListQuery.SortDir {
    public var description: String { rawValue }
}

extension MailchimpContracts1.Segments.Request.ListQuery {
    public enum SortField: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case createdAt = "created_at"
        case name
    }
}

extension MailchimpContracts1.Segments.Request.ListQuery {
    public enum SortDir: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case desc = "DESC"
    }
}

extension MailchimpContracts1.Segments.Reply.List.Links.Method {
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

extension MailchimpContracts1.Segments.Reply.List.Links {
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

extension MailchimpContracts1.Segments.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts1.Segments.Reply.List.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts1.Segments.Reply.List.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension MailchimpContracts1.Segments.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Segments: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var listId: String?
        public var readOnly: Bool?
        public var name: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            listId: String? = nil,
            readOnly: Bool? = nil,
            name: String? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.listId = listId
            self.readOnly = readOnly
            self.name = name
        }
    }
}
