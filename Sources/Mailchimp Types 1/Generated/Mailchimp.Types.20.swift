public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Mailchimp_Publications

extension Mailchimp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ECommercePromoCode: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [Mailchimp.ECommercePromoCode.Links]?
        public var code: String?
        public var createdAtForeign: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var enabled: Bool?
        public var id: String?
        public var redemptionUrl: String?
        public var updatedAtForeign: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var usageCount: Int64?

        public init(
            links: [Mailchimp.ECommercePromoCode.Links]? = nil,
            code: String? = nil,
            createdAtForeign: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            enabled: Bool? = nil,
            id: String? = nil,
            redemptionUrl: String? = nil,
            updatedAtForeign: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            usageCount: Int64? = nil
        ) {
            self.links = links
            self.code = code
            self.createdAtForeign = createdAtForeign
            self.enabled = enabled
            self.id = id
            self.redemptionUrl = redemptionUrl
            self.updatedAtForeign = updatedAtForeign
            self.usageCount = usageCount
        }
    }
}

extension Mailchimp.ECommercePromoCode.Links.Method {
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

extension Mailchimp.ECommercePromoCode.Links {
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

extension Mailchimp.ECommercePromoCode {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: Mailchimp.ECommercePromoCode.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: Mailchimp.ECommercePromoCode.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}
