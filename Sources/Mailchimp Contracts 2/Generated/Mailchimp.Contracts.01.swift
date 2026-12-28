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

extension MailchimpContracts2.Ecommerce {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Orders: Orders.Interface, Sendable {
        public protocol Interface {
            func list(_ query: MailchimpContracts2.Ecommerce.Orders.Request.ListQuery) async throws(Mailchimp.Failure) -> MailchimpContracts2.Ecommerce.Orders.Reply.List
        }
    }
}

extension MailchimpContracts2.Ecommerce.Orders: HTTP.Interface {}

extension MailchimpContracts2.Ecommerce.Orders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/ecommerce/orders"
        HTTP.Query.form(MailchimpContracts2.Ecommerce.Orders.Request.ListQuery.self)
    }
}

extension MailchimpContracts2.Ecommerce.Orders {
    public enum Request {}
}

extension MailchimpContracts2.Ecommerce.Orders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: Mailchimp.Joined<String>?
        public var excludeFields: Mailchimp.Joined<String>?
        public var count: Int64?
        public var offset: Int64?
        public var campaignId: String?
        public var outreachId: String?
        public var customerId: String?
        public var hasOutreach: Bool?

        public init(
            fields: Mailchimp.Joined<String>? = nil,
            excludeFields: Mailchimp.Joined<String>? = nil,
            count: Int64? = nil,
            offset: Int64? = nil,
            campaignId: String? = nil,
            outreachId: String? = nil,
            customerId: String? = nil,
            hasOutreach: Bool? = nil
        ) {
            self.fields = fields
            self.excludeFields = excludeFields
            self.count = count
            self.offset = offset
            self.campaignId = campaignId
            self.outreachId = outreachId
            self.customerId = customerId
            self.hasOutreach = hasOutreach
        }
    }
}

extension MailchimpContracts2.Ecommerce.Orders {
    public enum Reply {}
}

extension MailchimpContracts2.Ecommerce.Orders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts2.Ecommerce.Orders.Reply.List.Links]?
        public var orders: [Mailchimp.ECommerceOrder]?
        public var totalItems: Int64?

        public init(links: [MailchimpContracts2.Ecommerce.Orders.Reply.List.Links]? = nil, orders: [Mailchimp.ECommerceOrder]? = nil, totalItems: Int64? = nil) {
            self.links = links
            self.orders = orders
            self.totalItems = totalItems
        }
    }
}

extension MailchimpContracts2.Ecommerce.Orders.Reply.List.Links.Method {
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

extension MailchimpContracts2.Ecommerce.Orders.Reply.List.Links {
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

extension MailchimpContracts2.Ecommerce.Orders.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts2.Ecommerce.Orders.Reply.List.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts2.Ecommerce.Orders.Reply.List.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}
