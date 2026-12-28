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
    public struct MergeFields: MergeFields.Interface, Sendable {
        public protocol Interface {
            func list(listId: String, _ query: MailchimpContracts3.Lists.MergeFields.Request.ListQuery) async throws(Mailchimp.Failure) -> MailchimpContracts3.Lists.MergeFields.Reply.List
            func create(listId: String, _ request: MailchimpContracts3.Lists.MergeFields.Request.Create) async throws(Mailchimp.Failure) -> Mailchimp.MergeField
            func get(listId: String, mergeId: String, _ query: MailchimpContracts3.Lists.MergeFields.Request.GetQuery) async throws(Mailchimp.Failure) -> Mailchimp.MergeField
            func update(listId: String, mergeId: String, _ request: MailchimpContracts3.Lists.MergeFields.Request.Update) async throws(Mailchimp.Failure) -> Mailchimp.MergeField
            func delete(listId: String, mergeId: String) async throws(Mailchimp.Failure)
        }
    }
}

extension MailchimpContracts3.Lists.MergeFields: HTTP.Interface {}

extension MailchimpContracts3.Lists.MergeFields.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/lists"
        \.listId
        "merge-fields"
        HTTP.Query.form(MailchimpContracts3.Lists.MergeFields.Request.ListQuery.self)
    }
}

extension MailchimpContracts3.Lists.MergeFields.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "3.0/lists"
        \.listId
        "merge-fields"
        HTTP.Body.json(MailchimpContracts3.Lists.MergeFields.Request.Create.self)
    }
}

extension MailchimpContracts3.Lists.MergeFields.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/lists"
        \.listId
        "merge-fields"
        \.mergeId
        HTTP.Query.form(MailchimpContracts3.Lists.MergeFields.Request.GetQuery.self)
    }
}

extension MailchimpContracts3.Lists.MergeFields.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "3.0/lists"
        \.listId
        "merge-fields"
        \.mergeId
        HTTP.Body.json(MailchimpContracts3.Lists.MergeFields.Request.Update.self)
    }
}

extension MailchimpContracts3.Lists.MergeFields.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "3.0/lists"
        \.listId
        "merge-fields"
        \.mergeId
    }
}

extension MailchimpContracts3.Lists.MergeFields {
    public enum Request {}
}

extension MailchimpContracts3.Lists.MergeFields.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: Mailchimp.Joined<String>?
        public var excludeFields: Mailchimp.Joined<String>?
        public var count: Int64?
        public var offset: Int64?
        public var type: String?
        public var required: Bool?

        public init(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil, count: Int64? = nil, offset: Int64? = nil, type: String? = nil, required: Bool? = nil) {
            self.fields = fields
            self.excludeFields = excludeFields
            self.count = count
            self.offset = offset
            self.type = type
            self.required = required
        }
    }
}

extension MailchimpContracts3.Lists.MergeFields.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: MailchimpContracts3.Lists.MergeFields.Request.Create.TypeValue
        public var defaultValue: String?
        public var displayOrder: Int64?
        public var helpText: String?
        public var options: MailchimpContracts3.Lists.MergeFields.Request.Create.Options?
        public var `public`: Bool?
        public var required: Bool?
        public var tag: String?

        public init(
            name: String,
            type: MailchimpContracts3.Lists.MergeFields.Request.Create.TypeValue,
            defaultValue: String? = nil,
            displayOrder: Int64? = nil,
            helpText: String? = nil,
            options: MailchimpContracts3.Lists.MergeFields.Request.Create.Options? = nil,
            public: Bool? = nil,
            required: Bool? = nil,
            tag: String? = nil
        ) {
            self.name = name
            self.type = type
            self.defaultValue = defaultValue
            self.displayOrder = displayOrder
            self.helpText = helpText
            self.options = options
            self.`public` = `public`
            self.required = required
            self.tag = tag
        }
    }
}

extension MailchimpContracts3.Lists.MergeFields.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var excludeFields: Mailchimp.Joined<String>?
        public var fields: Mailchimp.Joined<String>?

        public init(excludeFields: Mailchimp.Joined<String>? = nil, fields: Mailchimp.Joined<String>? = nil) {
            self.excludeFields = excludeFields
            self.fields = fields
        }
    }
}

extension MailchimpContracts3.Lists.MergeFields.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var defaultValue: String?
        public var displayOrder: Int64?
        public var helpText: String?
        public var name: String?
        public var options: MailchimpContracts3.Lists.MergeFields.Request.Update.Options?
        public var `public`: Bool?
        public var required: Bool?
        public var tag: String?

        public init(
            defaultValue: String? = nil,
            displayOrder: Int64? = nil,
            helpText: String? = nil,
            name: String? = nil,
            options: MailchimpContracts3.Lists.MergeFields.Request.Update.Options? = nil,
            public: Bool? = nil,
            required: Bool? = nil,
            tag: String? = nil
        ) {
            self.defaultValue = defaultValue
            self.displayOrder = displayOrder
            self.helpText = helpText
            self.name = name
            self.options = options
            self.`public` = `public`
            self.required = required
            self.tag = tag
        }
    }
}

extension MailchimpContracts3.Lists.MergeFields {
    public enum Reply {}
}

extension MailchimpContracts3.Lists.MergeFields.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts3.Lists.MergeFields.Reply.List.Links]?
        public var listId: String?
        public var mergeFieldLimit: Int64?
        public var mergeFields: [Mailchimp.MergeField]?
        public var totalItems: Int64?

        public init(
            links: [MailchimpContracts3.Lists.MergeFields.Reply.List.Links]? = nil,
            listId: String? = nil,
            mergeFieldLimit: Int64? = nil,
            mergeFields: [Mailchimp.MergeField]? = nil,
            totalItems: Int64? = nil
        ) {
            self.links = links
            self.listId = listId
            self.mergeFieldLimit = mergeFieldLimit
            self.mergeFields = mergeFields
            self.totalItems = totalItems
        }
    }
}

extension MailchimpContracts3.Lists.MergeFields.Reply.List.Links.Method {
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

extension MailchimpContracts3.Lists.MergeFields.Reply.List.Links {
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

extension MailchimpContracts3.Lists.MergeFields.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts3.Lists.MergeFields.Reply.List.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts3.Lists.MergeFields.Reply.List.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension MailchimpContracts3.Lists.MergeFields.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "number": .number
            case "address": .address
            case "phone": .phone
            case "date": .date
            case "url": .url
            case "imageurl": .imageurl
            case "radio": .radio
            case "dropdown": .dropdown
            case "birthday": .birthday
            case "zip": .zip
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .number: "number"
        case .address: "address"
        case .phone: "phone"
        case .date: "date"
        case .url: "url"
        case .imageurl: "imageurl"
        case .radio: "radio"
        case .dropdown: "dropdown"
        case .birthday: "birthday"
        case .zip: "zip"
        case .other(let value): value
        }
    }
}

extension MailchimpContracts3.Lists.MergeFields.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Options: Hashable, Sendable, JSON.Coded {
        public var choices: [String]?
        public var dateFormat: String?
        public var defaultCountry: Int64?
        public var phoneFormat: String?
        public var size: Int64?

        public init(choices: [String]? = nil, dateFormat: String? = nil, defaultCountry: Int64? = nil, phoneFormat: String? = nil, size: Int64? = nil) {
            self.choices = choices
            self.dateFormat = dateFormat
            self.defaultCountry = defaultCountry
            self.phoneFormat = phoneFormat
            self.size = size
        }
    }
}

extension MailchimpContracts3.Lists.MergeFields.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case number
        case address
        case phone
        case date
        case url
        case imageurl
        case radio
        case dropdown
        case birthday
        case zip
        case other(String)
    }
}

extension MailchimpContracts3.Lists.MergeFields.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Options: Hashable, Sendable, JSON.Coded {
        public var choices: [String]?
        public var dateFormat: String?
        public var defaultCountry: Int64?
        public var phoneFormat: String?

        public init(choices: [String]? = nil, dateFormat: String? = nil, defaultCountry: Int64? = nil, phoneFormat: String? = nil) {
            self.choices = choices
            self.dateFormat = dateFormat
            self.defaultCountry = defaultCountry
            self.phoneFormat = phoneFormat
        }
    }
}
