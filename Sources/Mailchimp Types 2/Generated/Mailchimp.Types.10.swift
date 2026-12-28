import Coder_Macros
public import JSON
public import JSON_Macros
public import Mailchimp_Publications

extension Mailchimp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MergeField: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [Mailchimp.MergeField.Links]?
        public var defaultValue: String?
        public var displayOrder: Int64?
        public var helpText: String?
        public var listId: String?
        public var mergeFieldLimit: Int64?
        public var mergeId: Int64?
        public var name: String?
        public var options: Mailchimp.MergeField.Options?
        public var `public`: Bool?
        public var required: Bool?
        public var tag: String?
        public var totalItems: Int64?
        public var type: Mailchimp.MergeField.TypeValue?

        public init(
            links: [Mailchimp.MergeField.Links]? = nil,
            defaultValue: String? = nil,
            displayOrder: Int64? = nil,
            helpText: String? = nil,
            listId: String? = nil,
            mergeFieldLimit: Int64? = nil,
            mergeId: Int64? = nil,
            name: String? = nil,
            options: Mailchimp.MergeField.Options? = nil,
            public: Bool? = nil,
            required: Bool? = nil,
            tag: String? = nil,
            totalItems: Int64? = nil,
            type: Mailchimp.MergeField.TypeValue? = nil
        ) {
            self.links = links
            self.defaultValue = defaultValue
            self.displayOrder = displayOrder
            self.helpText = helpText
            self.listId = listId
            self.mergeFieldLimit = mergeFieldLimit
            self.mergeId = mergeId
            self.name = name
            self.options = options
            self.`public` = `public`
            self.required = required
            self.tag = tag
            self.totalItems = totalItems
            self.type = type
        }
    }
}

extension Mailchimp.MergeField.Links.Method {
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

extension Mailchimp.MergeField.Links {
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

extension Mailchimp.MergeField.TypeValue {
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

extension Mailchimp.MergeField {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: Mailchimp.MergeField.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: Mailchimp.MergeField.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension Mailchimp.MergeField {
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

extension Mailchimp.MergeField {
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
