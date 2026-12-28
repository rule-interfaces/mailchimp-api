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

extension MailchimpContracts3.Lists {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Activity: Activity.Interface, Sendable {
        public protocol Interface {
            func list(listId: String, _ query: MailchimpContracts3.Lists.Activity.Request.ListQuery) async throws(Mailchimp.Failure) -> MailchimpContracts3.Lists.Activity.Reply.List
        }
    }
}

extension MailchimpContracts3.Lists.Activity: HTTP.Interface {}

extension MailchimpContracts3.Lists.Activity.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/lists"
        \.listId
        "activity"
        HTTP.Query.form(MailchimpContracts3.Lists.Activity.Request.ListQuery.self)
    }
}

extension MailchimpContracts3.Lists.Activity {
    public enum Request {}
}

extension MailchimpContracts3.Lists.Activity.Request {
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

extension MailchimpContracts3.Lists.Activity {
    public enum Reply {}
}

extension MailchimpContracts3.Lists.Activity.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts3.Lists.Activity.Reply.List.Links]?
        public var activity: [MailchimpContracts3.Lists.Activity.Reply.List.Activity]?
        public var listId: String?
        public var totalItems: Int64?

        public init(
            links: [MailchimpContracts3.Lists.Activity.Reply.List.Links]? = nil,
            activity: [MailchimpContracts3.Lists.Activity.Reply.List.Activity]? = nil,
            listId: String? = nil,
            totalItems: Int64? = nil
        ) {
            self.links = links
            self.activity = activity
            self.listId = listId
            self.totalItems = totalItems
        }
    }
}

extension MailchimpContracts3.Lists.Activity.Reply.List.Links.Method {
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

extension MailchimpContracts3.Lists.Activity.Reply.List.Links {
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

extension MailchimpContracts3.Lists.Activity.Reply.List.Activity.Links.Method {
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

extension MailchimpContracts3.Lists.Activity.Reply.List.Activity.Links {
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

extension MailchimpContracts3.Lists.Activity.Reply.List.Activity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts3.Lists.Activity.Reply.List.Activity.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts3.Lists.Activity.Reply.List.Activity.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension MailchimpContracts3.Lists.Activity.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts3.Lists.Activity.Reply.List.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts3.Lists.Activity.Reply.List.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension MailchimpContracts3.Lists.Activity.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Activity: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts3.Lists.Activity.Reply.List.Activity.Links]?
        public var day: String?
        public var emailsSent: Int64?
        public var hardBounce: Int64?
        public var otherAdds: Int64?
        public var otherRemoves: Int64?
        public var recipientClicks: Int64?
        public var softBounce: Int64?
        public var subs: Int64?
        public var uniqueOpens: Int64?
        public var unsubs: Int64?

        public init(
            links: [MailchimpContracts3.Lists.Activity.Reply.List.Activity.Links]? = nil,
            day: String? = nil,
            emailsSent: Int64? = nil,
            hardBounce: Int64? = nil,
            otherAdds: Int64? = nil,
            otherRemoves: Int64? = nil,
            recipientClicks: Int64? = nil,
            softBounce: Int64? = nil,
            subs: Int64? = nil,
            uniqueOpens: Int64? = nil,
            unsubs: Int64? = nil
        ) {
            self.links = links
            self.day = day
            self.emailsSent = emailsSent
            self.hardBounce = hardBounce
            self.otherAdds = otherAdds
            self.otherRemoves = otherRemoves
            self.recipientClicks = recipientClicks
            self.softBounce = softBounce
            self.subs = subs
            self.uniqueOpens = uniqueOpens
            self.unsubs = unsubs
        }
    }
}
