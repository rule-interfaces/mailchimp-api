import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mailchimp_Publications
public import Mailchimp_Types

extension MailchimpContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ecommerce: Ecommerce.Interface, Sendable {
        public protocol Interface {
            var orders: MailchimpContracts2.Ecommerce.Orders { get }
            var stores: MailchimpContracts2.Ecommerce.Stores { get }
            func get() async throws(Mailchimp.Failure) -> MailchimpContracts2.Ecommerce.Reply.Get
        }
    }
}

extension MailchimpContracts2.Ecommerce: HTTP.Interface {}

extension MailchimpContracts2.Ecommerce.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/ecommerce"
    }
}

extension MailchimpContracts2.Ecommerce {
    public enum Reply {}
}

extension MailchimpContracts2.Ecommerce.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts2.Ecommerce.Reply.Get.Links]?

        public init(links: [MailchimpContracts2.Ecommerce.Reply.Get.Links]? = nil) {
            self.links = links
        }
    }
}

extension MailchimpContracts2.Ecommerce.Reply.Get.Links.Method {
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

extension MailchimpContracts2.Ecommerce.Reply.Get.Links {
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

extension MailchimpContracts2.Ecommerce.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts2.Ecommerce.Reply.Get.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts2.Ecommerce.Reply.Get.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}
