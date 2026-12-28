import Coder_Macros
public import JSON
public import JSON_Macros
public import Mailchimp_Publications

extension Mailchimp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InterestCategory: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [Mailchimp.InterestCategory.Links]?
        public var displayOrder: Int64?
        public var id: String?
        public var listId: String?
        public var title: String?
        public var type: Mailchimp.InterestCategory.TypeValue?

        public init(
            links: [Mailchimp.InterestCategory.Links]? = nil,
            displayOrder: Int64? = nil,
            id: String? = nil,
            listId: String? = nil,
            title: String? = nil,
            type: Mailchimp.InterestCategory.TypeValue? = nil
        ) {
            self.links = links
            self.displayOrder = displayOrder
            self.id = id
            self.listId = listId
            self.title = title
            self.type = type
        }
    }
}

extension Mailchimp.InterestCategory.Links.Method {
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

extension Mailchimp.InterestCategory.Links {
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

extension Mailchimp.InterestCategory.TypeValue {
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

extension Mailchimp.InterestCategory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: Mailchimp.InterestCategory.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: Mailchimp.InterestCategory.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension Mailchimp.InterestCategory {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case checkboxes
        case dropdown
        case radio
        case hidden
        case other(String)
    }
}
