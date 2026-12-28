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

extension MailchimpContracts3.Lists.InterestCategories {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Interests: Interests.Interface, Sendable {
        public protocol Interface {
            func list(
                listId: String,
                interestCategoryId: String,
                _ query: MailchimpContracts3.Lists.InterestCategories.Interests.Request.ListQuery
            ) async throws(Mailchimp.Failure) -> MailchimpContracts3.Lists.InterestCategories.Interests.Reply.List
            func create(
                listId: String,
                interestCategoryId: String,
                _ request: MailchimpContracts3.Lists.InterestCategories.Interests.Request.Create
            ) async throws(Mailchimp.Failure) -> Mailchimp.Interest
            func get(
                listId: String,
                interestCategoryId: String,
                interestId: String,
                _ query: MailchimpContracts3.Lists.InterestCategories.Interests.Request.GetQuery
            ) async throws(Mailchimp.Failure) -> Mailchimp.Interest
            func update(
                listId: String,
                interestCategoryId: String,
                interestId: String,
                _ request: MailchimpContracts3.Lists.InterestCategories.Interests.Request.Update
            ) async throws(Mailchimp.Failure) -> Mailchimp.Interest
            func delete(listId: String, interestCategoryId: String, interestId: String) async throws(Mailchimp.Failure)
        }
    }
}

extension MailchimpContracts3.Lists.InterestCategories.Interests: HTTP.Interface {}

extension MailchimpContracts3.Lists.InterestCategories.Interests.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/lists"
        \.listId
        "interest-categories"
        \.interestCategoryId
        "interests"
        HTTP.Query.form(MailchimpContracts3.Lists.InterestCategories.Interests.Request.ListQuery.self)
    }
}

extension MailchimpContracts3.Lists.InterestCategories.Interests.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "3.0/lists"
        \.listId
        "interest-categories"
        \.interestCategoryId
        "interests"
        HTTP.Body.json(MailchimpContracts3.Lists.InterestCategories.Interests.Request.Create.self)
    }
}

extension MailchimpContracts3.Lists.InterestCategories.Interests.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/lists"
        \.listId
        "interest-categories"
        \.interestCategoryId
        "interests"
        \.interestId
        HTTP.Query.form(MailchimpContracts3.Lists.InterestCategories.Interests.Request.GetQuery.self)
    }
}

extension MailchimpContracts3.Lists.InterestCategories.Interests.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "3.0/lists"
        \.listId
        "interest-categories"
        \.interestCategoryId
        "interests"
        \.interestId
        HTTP.Body.json(MailchimpContracts3.Lists.InterestCategories.Interests.Request.Update.self)
    }
}

extension MailchimpContracts3.Lists.InterestCategories.Interests.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "3.0/lists"
        \.listId
        "interest-categories"
        \.interestCategoryId
        "interests"
        \.interestId
    }
}

extension MailchimpContracts3.Lists.InterestCategories.Interests {
    public enum Request {}
}

extension MailchimpContracts3.Lists.InterestCategories.Interests.Request {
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

extension MailchimpContracts3.Lists.InterestCategories.Interests.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var displayOrder: Int64?

        public init(name: String, displayOrder: Int64? = nil) {
            self.name = name
            self.displayOrder = displayOrder
        }
    }
}

extension MailchimpContracts3.Lists.InterestCategories.Interests.Request {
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

extension MailchimpContracts3.Lists.InterestCategories.Interests.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var displayOrder: Int64?
        public var name: String?

        public init(displayOrder: Int64? = nil, name: String? = nil) {
            self.displayOrder = displayOrder
            self.name = name
        }
    }
}

extension MailchimpContracts3.Lists.InterestCategories.Interests {
    public enum Reply {}
}

extension MailchimpContracts3.Lists.InterestCategories.Interests.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts3.Lists.InterestCategories.Interests.Reply.List.Links]?
        public var categoryId: String?
        public var interests: [Mailchimp.Interest]?
        public var listId: String?
        public var totalItems: Int64?

        public init(
            links: [MailchimpContracts3.Lists.InterestCategories.Interests.Reply.List.Links]? = nil,
            categoryId: String? = nil,
            interests: [Mailchimp.Interest]? = nil,
            listId: String? = nil,
            totalItems: Int64? = nil
        ) {
            self.links = links
            self.categoryId = categoryId
            self.interests = interests
            self.listId = listId
            self.totalItems = totalItems
        }
    }
}

extension MailchimpContracts3.Lists.InterestCategories.Interests.Reply.List.Links.Method {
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

extension MailchimpContracts3.Lists.InterestCategories.Interests.Reply.List.Links {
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

extension MailchimpContracts3.Lists.InterestCategories.Interests.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts3.Lists.InterestCategories.Interests.Reply.List.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(
            href: String? = nil,
            method: MailchimpContracts3.Lists.InterestCategories.Interests.Reply.List.Links.Method? = nil,
            rel: String? = nil,
            schema: String? = nil,
            targetSchema: String? = nil
        ) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}
