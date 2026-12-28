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

extension MailchimpContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batches: Batches.Interface, Sendable {
        public protocol Interface {
            func list(_ query: MailchimpContracts1.Batches.Request.ListQuery) async throws(Mailchimp.Failure) -> MailchimpContracts1.Batches.Reply.List
            func create(_ request: MailchimpContracts1.Batches.Request.Create) async throws(Mailchimp.Failure) -> Mailchimp.Batch
            func get(batchId: String, _ query: MailchimpContracts1.Batches.Request.GetQuery) async throws(Mailchimp.Failure) -> Mailchimp.Batch
            func delete(batchId: String) async throws(Mailchimp.Failure)
        }
    }
}

extension MailchimpContracts1.Batches: HTTP.Interface {}

extension MailchimpContracts1.Batches.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/batches"
        HTTP.Query.form(MailchimpContracts1.Batches.Request.ListQuery.self)
    }
}

extension MailchimpContracts1.Batches.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "3.0/batches"
        HTTP.Body.json(MailchimpContracts1.Batches.Request.Create.self)
    }
}

extension MailchimpContracts1.Batches.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/batches"
        \.batchId
        HTTP.Query.form(MailchimpContracts1.Batches.Request.GetQuery.self)
    }
}

extension MailchimpContracts1.Batches.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "3.0/batches"
        \.batchId
    }
}

extension MailchimpContracts1.Batches {
    public enum Request {}
}

extension MailchimpContracts1.Batches.Request {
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

extension MailchimpContracts1.Batches.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var operations: [MailchimpContracts1.Batches.Request.Create.Operations]

        public init(operations: [MailchimpContracts1.Batches.Request.Create.Operations]) {
            self.operations = operations
        }
    }
}

extension MailchimpContracts1.Batches.Request {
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

extension MailchimpContracts1.Batches {
    public enum Reply {}
}

extension MailchimpContracts1.Batches.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts1.Batches.Reply.List.Links]?
        public var batches: [Mailchimp.Batch]?
        public var totalItems: Int64?

        public init(links: [MailchimpContracts1.Batches.Reply.List.Links]? = nil, batches: [Mailchimp.Batch]? = nil, totalItems: Int64? = nil) {
            self.links = links
            self.batches = batches
            self.totalItems = totalItems
        }
    }
}

extension MailchimpContracts1.Batches.Reply.List.Links.Method {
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

extension MailchimpContracts1.Batches.Reply.List.Links {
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

extension MailchimpContracts1.Batches.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts1.Batches.Reply.List.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts1.Batches.Reply.List.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension MailchimpContracts1.Batches.Request.Create.Operations.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GET": .get2
            case "get": .get
            case "POST": .post2
            case "post": .post
            case "PUT": .put2
            case "put": .put
            case "PATCH": .patch2
            case "patch": .patch
            case "DELETE": .delete2
            case "delete": .delete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .get2: "GET"
        case .get: "get"
        case .post2: "POST"
        case .post: "post"
        case .put2: "PUT"
        case .put: "put"
        case .patch2: "PATCH"
        case .patch: "patch"
        case .delete2: "DELETE"
        case .delete: "delete"
        case .other(let value): value
        }
    }
}

extension MailchimpContracts1.Batches.Request.Create.Operations {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get2
        case get
        case post2
        case post
        case put2
        case put
        case patch2
        case patch
        case delete2
        case delete
        case other(String)
    }
}

extension MailchimpContracts1.Batches.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Operations: Hashable, Sendable, JSON.Coded {
        public var method: MailchimpContracts1.Batches.Request.Create.Operations.Method
        public var path: String
        public var body: String?
        public var headers: JSON?
        public var operationId: String?
        public var params: JSON?

        public init(method: MailchimpContracts1.Batches.Request.Create.Operations.Method, path: String, body: String? = nil, headers: JSON? = nil, operationId: String? = nil, params: JSON? = nil) {
            self.method = method
            self.path = path
            self.body = body
            self.headers = headers
            self.operationId = operationId
            self.params = params
        }
    }
}
