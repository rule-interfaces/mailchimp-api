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

extension MailchimpContracts3.Lists {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct InterestCategories: InterestCategories.Interface, Sendable {
        public protocol Interface {
            var interests: MailchimpContracts3.Lists.InterestCategories.Interests { get }
            func list(
                listId: String,
                _ query: MailchimpContracts3.Lists.InterestCategories.Request.ListQuery
            ) async throws(Mailchimp.Failure) -> MailchimpContracts3.Lists.InterestCategories.Reply.List
            func create(listId: String, _ request: MailchimpContracts3.Lists.InterestCategories.Request.Create) async throws(Mailchimp.Failure) -> Mailchimp.InterestCategory
            func get(listId: String, interestCategoryId: String, _ query: MailchimpContracts3.Lists.InterestCategories.Request.GetQuery) async throws(Mailchimp.Failure) -> Mailchimp.InterestCategory
            func update(
                listId: String,
                interestCategoryId: String,
                _ request: MailchimpContracts3.Lists.InterestCategories.Request.Update
            ) async throws(Mailchimp.Failure) -> Mailchimp.InterestCategory
            func delete(listId: String, interestCategoryId: String) async throws(Mailchimp.Failure)
        }
    }
}

extension MailchimpContracts3.Lists.InterestCategories: HTTP.Interface {}

extension MailchimpContracts3.Lists.InterestCategories.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/lists"
        \.listId
        "interest-categories"
        HTTP.Query.form(MailchimpContracts3.Lists.InterestCategories.Request.ListQuery.self)
    }
}

extension MailchimpContracts3.Lists.InterestCategories.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "3.0/lists"
        \.listId
        "interest-categories"
        HTTP.Body.json(MailchimpContracts3.Lists.InterestCategories.Request.Create.self)
    }
}

extension MailchimpContracts3.Lists.InterestCategories.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/lists"
        \.listId
        "interest-categories"
        \.interestCategoryId
        HTTP.Query.form(MailchimpContracts3.Lists.InterestCategories.Request.GetQuery.self)
    }
}

extension MailchimpContracts3.Lists.InterestCategories.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "3.0/lists"
        \.listId
        "interest-categories"
        \.interestCategoryId
        HTTP.Body.json(MailchimpContracts3.Lists.InterestCategories.Request.Update.self)
    }
}

extension MailchimpContracts3.Lists.InterestCategories.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "3.0/lists"
        \.listId
        "interest-categories"
        \.interestCategoryId
    }
}

extension MailchimpContracts3.Lists.InterestCategories {
    public enum Request {}
}

extension MailchimpContracts3.Lists.InterestCategories.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: Mailchimp.Joined<String>?
        public var excludeFields: Mailchimp.Joined<String>?
        public var count: Int64?
        public var offset: Int64?
        public var type: String?
        public var sortField: MailchimpContracts3.Lists.InterestCategories.Request.ListQuery.SortField?
        public var sortDir: MailchimpContracts3.Lists.InterestCategories.Request.ListQuery.SortDir?

        public init(
            fields: Mailchimp.Joined<String>? = nil,
            excludeFields: Mailchimp.Joined<String>? = nil,
            count: Int64? = nil,
            offset: Int64? = nil,
            type: String? = nil,
            sortField: MailchimpContracts3.Lists.InterestCategories.Request.ListQuery.SortField? = nil,
            sortDir: MailchimpContracts3.Lists.InterestCategories.Request.ListQuery.SortDir? = nil
        ) {
            self.fields = fields
            self.excludeFields = excludeFields
            self.count = count
            self.offset = offset
            self.type = type
            self.sortField = sortField
            self.sortDir = sortDir
        }
    }
}

extension MailchimpContracts3.Lists.InterestCategories.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var type: MailchimpContracts3.Lists.InterestCategories.Request.Create.TypeValue
        public var displayOrder: Int64?

        public init(title: String, type: MailchimpContracts3.Lists.InterestCategories.Request.Create.TypeValue, displayOrder: Int64? = nil) {
            self.title = title
            self.type = type
            self.displayOrder = displayOrder
        }
    }
}

extension MailchimpContracts3.Lists.InterestCategories.Request {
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

extension MailchimpContracts3.Lists.InterestCategories.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var displayOrder: Int64?
        public var title: String?
        public var type: MailchimpContracts3.Lists.InterestCategories.Request.Update.TypeValue?

        public init(displayOrder: Int64? = nil, title: String? = nil, type: MailchimpContracts3.Lists.InterestCategories.Request.Update.TypeValue? = nil) {
            self.displayOrder = displayOrder
            self.title = title
            self.type = type
        }
    }
}

extension MailchimpContracts3.Lists.InterestCategories {
    public enum Reply {}
}

extension MailchimpContracts3.Lists.InterestCategories.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts3.Lists.InterestCategories.Reply.List.Links]?
        public var categories: [Mailchimp.InterestCategory]?
        public var listId: String?
        public var totalItems: Int64?

        public init(links: [MailchimpContracts3.Lists.InterestCategories.Reply.List.Links]? = nil, categories: [Mailchimp.InterestCategory]? = nil, listId: String? = nil, totalItems: Int64? = nil) {
            self.links = links
            self.categories = categories
            self.listId = listId
            self.totalItems = totalItems
        }
    }
}

extension MailchimpContracts3.Lists.InterestCategories.Request.ListQuery.SortField {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.InterestCategories.Request.ListQuery.SortDir {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Lists.InterestCategories.Request.ListQuery {
    public enum SortField: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case displayOrder = "display_order"
    }
}

extension MailchimpContracts3.Lists.InterestCategories.Request.ListQuery {
    public enum SortDir: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case desc = "DESC"
    }
}

extension MailchimpContracts3.Lists.InterestCategories.Reply.List.Links.Method {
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

extension MailchimpContracts3.Lists.InterestCategories.Reply.List.Links {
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

extension MailchimpContracts3.Lists.InterestCategories.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts3.Lists.InterestCategories.Reply.List.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts3.Lists.InterestCategories.Reply.List.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension MailchimpContracts3.Lists.InterestCategories.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "checkboxes": .checkboxes
            case "dropdown": .dropdown
            case "radio": .radio
            case "hidden": .hidden
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .checkboxes: "checkboxes"
        case .dropdown: "dropdown"
        case .radio: "radio"
        case .hidden: "hidden"
        case .other(let value): value
        }
    }
}

extension MailchimpContracts3.Lists.InterestCategories.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case checkboxes
        case dropdown
        case radio
        case hidden
        case other(String)
    }
}

extension MailchimpContracts3.Lists.InterestCategories.Request.Update.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "checkboxes": .checkboxes
            case "dropdown": .dropdown
            case "radio": .radio
            case "hidden": .hidden
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .checkboxes: "checkboxes"
        case .dropdown: "dropdown"
        case .radio: "radio"
        case .hidden: "hidden"
        case .other(let value): value
        }
    }
}

extension MailchimpContracts3.Lists.InterestCategories.Request.Update {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case checkboxes
        case dropdown
        case radio
        case hidden
        case other(String)
    }
}
