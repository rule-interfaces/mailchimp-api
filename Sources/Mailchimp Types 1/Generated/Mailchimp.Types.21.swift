public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Mailchimp_Publications

extension Mailchimp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ECommercePromoRule: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [Mailchimp.ECommercePromoRule.Links]?
        public var amount: Double?
        public var createdAtForeign: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var enabled: Bool?
        public var endsAt: String?
        public var id: String?
        public var startsAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var target: Mailchimp.ECommercePromoRule.Target?
        public var title: String?
        public var type: Mailchimp.ECommercePromoRule.TypeValue?
        public var updatedAtForeign: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            links: [Mailchimp.ECommercePromoRule.Links]? = nil,
            amount: Double? = nil,
            createdAtForeign: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            enabled: Bool? = nil,
            endsAt: String? = nil,
            id: String? = nil,
            startsAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            target: Mailchimp.ECommercePromoRule.Target? = nil,
            title: String? = nil,
            type: Mailchimp.ECommercePromoRule.TypeValue? = nil,
            updatedAtForeign: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.links = links
            self.amount = amount
            self.createdAtForeign = createdAtForeign
            self.description = description
            self.enabled = enabled
            self.endsAt = endsAt
            self.id = id
            self.startsAt = startsAt
            self.target = target
            self.title = title
            self.type = type
            self.updatedAtForeign = updatedAtForeign
        }
    }
}

extension Mailchimp.ECommercePromoRule.Links.Method {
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

extension Mailchimp.ECommercePromoRule.Links {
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

extension Mailchimp.ECommercePromoRule.Target {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "per_item": .perItem
            case "total": .total
            case "shipping": .shipping
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .perItem: "per_item"
        case .total: "total"
        case .shipping: "shipping"
        case .other(let value): value
        }
    }
}

extension Mailchimp.ECommercePromoRule.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fixed": .fixed
            case "percentage": .percentage
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fixed: "fixed"
        case .percentage: "percentage"
        case .other(let value): value
        }
    }
}

extension Mailchimp.ECommercePromoRule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: Mailchimp.ECommercePromoRule.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: Mailchimp.ECommercePromoRule.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension Mailchimp.ECommercePromoRule {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case perItem
        case total
        case shipping
        case other(String)
    }
}

extension Mailchimp.ECommercePromoRule {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixed
        case percentage
        case other(String)
    }
}
