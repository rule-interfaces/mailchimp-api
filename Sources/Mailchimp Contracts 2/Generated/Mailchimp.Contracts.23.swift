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

extension MailchimpContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LandingPages: LandingPages.Interface, Sendable {
        public protocol Interface {
            var actions: MailchimpContracts2.LandingPages.Actions { get }
            var content: MailchimpContracts2.LandingPages.Content { get }
            func list(_ query: MailchimpContracts2.LandingPages.Request.ListQuery) async throws(Mailchimp.Failure) -> MailchimpContracts2.LandingPages.Reply.List
            func create(
                _ query: MailchimpContracts2.LandingPages.Request.CreateQuery,
                _ request: MailchimpContracts2.LandingPages.Request.Create
            ) async throws(Mailchimp.Failure) -> Mailchimp.LandingPage
            func get(pageId: String, _ query: MailchimpContracts2.LandingPages.Request.GetQuery) async throws(Mailchimp.Failure) -> Mailchimp.LandingPage
            func update(pageId: String, _ request: MailchimpContracts2.LandingPages.Request.Update) async throws(Mailchimp.Failure) -> Mailchimp.LandingPage
            func delete(pageId: String) async throws(Mailchimp.Failure)
        }
    }
}

extension MailchimpContracts2.LandingPages: HTTP.Interface {}

extension MailchimpContracts2.LandingPages.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/landing-pages"
        HTTP.Query.form(MailchimpContracts2.LandingPages.Request.ListQuery.self)
    }
}

extension MailchimpContracts2.LandingPages.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "3.0/landing-pages"
        HTTP.Query.form(MailchimpContracts2.LandingPages.Request.CreateQuery.self)
        HTTP.Body.json(MailchimpContracts2.LandingPages.Request.Create.self)
    }
}

extension MailchimpContracts2.LandingPages.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/landing-pages"
        \.pageId
        HTTP.Query.form(MailchimpContracts2.LandingPages.Request.GetQuery.self)
    }
}

extension MailchimpContracts2.LandingPages.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "3.0/landing-pages"
        \.pageId
        HTTP.Body.json(MailchimpContracts2.LandingPages.Request.Update.self)
    }
}

extension MailchimpContracts2.LandingPages.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "3.0/landing-pages"
        \.pageId
    }
}

extension MailchimpContracts2.LandingPages {
    public enum Request {}
}

extension MailchimpContracts2.LandingPages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var sortDir: MailchimpContracts2.LandingPages.Request.ListQuery.SortDir?
        public var sortField: MailchimpContracts2.LandingPages.Request.ListQuery.SortField?
        public var fields: Mailchimp.Joined<String>?
        public var excludeFields: Mailchimp.Joined<String>?
        public var count: Int64?

        public init(
            sortDir: MailchimpContracts2.LandingPages.Request.ListQuery.SortDir? = nil,
            sortField: MailchimpContracts2.LandingPages.Request.ListQuery.SortField? = nil,
            fields: Mailchimp.Joined<String>? = nil,
            excludeFields: Mailchimp.Joined<String>? = nil,
            count: Int64? = nil
        ) {
            self.sortDir = sortDir
            self.sortField = sortField
            self.fields = fields
            self.excludeFields = excludeFields
            self.count = count
        }
    }
}

extension MailchimpContracts2.LandingPages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var useDefaultList: Bool?

        public init(useDefaultList: Bool? = nil) {
            self.useDefaultList = useDefaultList
        }
    }
}

extension MailchimpContracts2.LandingPages.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var listId: String?
        public var name: String?
        public var storeId: String?
        public var templateId: Int64?
        public var title: String?
        public var tracking: MailchimpContracts2.LandingPages.Request.Create.Tracking?
        public var type: MailchimpContracts2.LandingPages.Request.Create.TypeValue?

        public init(
            description: String? = nil,
            listId: String? = nil,
            name: String? = nil,
            storeId: String? = nil,
            templateId: Int64? = nil,
            title: String? = nil,
            tracking: MailchimpContracts2.LandingPages.Request.Create.Tracking? = nil,
            type: MailchimpContracts2.LandingPages.Request.Create.TypeValue? = nil
        ) {
            self.description = description
            self.listId = listId
            self.name = name
            self.storeId = storeId
            self.templateId = templateId
            self.title = title
            self.tracking = tracking
            self.type = type
        }
    }
}

extension MailchimpContracts2.LandingPages.Request {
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

extension MailchimpContracts2.LandingPages.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var listId: String?
        public var name: String?
        public var storeId: String?
        public var title: String?
        public var tracking: MailchimpContracts2.LandingPages.Request.Update.Tracking?

        public init(
            description: String? = nil,
            listId: String? = nil,
            name: String? = nil,
            storeId: String? = nil,
            title: String? = nil,
            tracking: MailchimpContracts2.LandingPages.Request.Update.Tracking? = nil
        ) {
            self.description = description
            self.listId = listId
            self.name = name
            self.storeId = storeId
            self.title = title
            self.tracking = tracking
        }
    }
}

extension MailchimpContracts2.LandingPages {
    public enum Reply {}
}

extension MailchimpContracts2.LandingPages.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts2.LandingPages.Reply.List.Links]?
        public var landingPages: [Mailchimp.LandingPage]?
        public var totalItems: Int64?

        public init(links: [MailchimpContracts2.LandingPages.Reply.List.Links]? = nil, landingPages: [Mailchimp.LandingPage]? = nil, totalItems: Int64? = nil) {
            self.links = links
            self.landingPages = landingPages
            self.totalItems = totalItems
        }
    }
}

extension MailchimpContracts2.LandingPages.Request.ListQuery.SortDir {
    public var description: String { rawValue }
}

extension MailchimpContracts2.LandingPages.Request.ListQuery.SortField {
    public var description: String { rawValue }
}

extension MailchimpContracts2.LandingPages.Request.ListQuery {
    public enum SortDir: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case desc = "DESC"
    }
}

extension MailchimpContracts2.LandingPages.Request.ListQuery {
    public enum SortField: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }
}

extension MailchimpContracts2.LandingPages.Reply.List.Links.Method {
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

extension MailchimpContracts2.LandingPages.Reply.List.Links {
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

extension MailchimpContracts2.LandingPages.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts2.LandingPages.Reply.List.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts2.LandingPages.Reply.List.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension MailchimpContracts2.LandingPages.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "signup": .signup
            case "product": .product
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .signup: "signup"
        case .product: "product"
        case .other(let value): value
        }
    }
}

extension MailchimpContracts2.LandingPages.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tracking: Hashable, Sendable, JSON.Coded {
        public var enableRestrictedDataProcessing: Bool?
        public var trackWithMailchimp: Bool?

        public init(enableRestrictedDataProcessing: Bool? = nil, trackWithMailchimp: Bool? = nil) {
            self.enableRestrictedDataProcessing = enableRestrictedDataProcessing
            self.trackWithMailchimp = trackWithMailchimp
        }
    }
}

extension MailchimpContracts2.LandingPages.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case signup
        case product
        case other(String)
    }
}

extension MailchimpContracts2.LandingPages.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tracking: Hashable, Sendable, JSON.Coded {
        public var enableRestrictedDataProcessing: Bool?
        public var trackWithMailchimp: Bool?

        public init(enableRestrictedDataProcessing: Bool? = nil, trackWithMailchimp: Bool? = nil) {
            self.enableRestrictedDataProcessing = enableRestrictedDataProcessing
            self.trackWithMailchimp = trackWithMailchimp
        }
    }
}
