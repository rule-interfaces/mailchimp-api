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
public import Mailchimp_Types_1

extension MailchimpContracts2.Ecommerce.Stores.PromoRules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PromoCodes: PromoCodes.Interface, Sendable {
        public protocol Interface {
            func list(
                storeId: String,
                promoRuleId: String,
                _ query: MailchimpContracts2.Ecommerce.Stores.PromoRules.PromoCodes.Request.ListQuery
            ) async throws(Mailchimp.Failure) -> MailchimpContracts2.Ecommerce.Stores.PromoRules.PromoCodes.Reply.List
            func create(
                storeId: String,
                promoRuleId: String,
                _ request: MailchimpContracts2.Ecommerce.Stores.PromoRules.PromoCodes.Request.Create
            ) async throws(Mailchimp.Failure) -> Mailchimp.ECommercePromoCode
            func get(
                storeId: String,
                promoRuleId: String,
                promoCodeId: String,
                _ query: MailchimpContracts2.Ecommerce.Stores.PromoRules.PromoCodes.Request.GetQuery
            ) async throws(Mailchimp.Failure) -> Mailchimp.ECommercePromoCode
            func update(
                storeId: String,
                promoRuleId: String,
                promoCodeId: String,
                _ request: MailchimpContracts2.Ecommerce.Stores.PromoRules.PromoCodes.Request.Update
            ) async throws(Mailchimp.Failure) -> Mailchimp.ECommercePromoCode
            func delete(storeId: String, promoRuleId: String, promoCodeId: String) async throws(Mailchimp.Failure)
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.PromoCodes: HTTP.Interface {}

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.PromoCodes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/ecommerce/stores"
        \.storeId
        "promo-rules"
        \.promoRuleId
        "promo-codes"
        HTTP.Query.form(MailchimpContracts2.Ecommerce.Stores.PromoRules.PromoCodes.Request.ListQuery.self)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.PromoCodes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "3.0/ecommerce/stores"
        \.storeId
        "promo-rules"
        \.promoRuleId
        "promo-codes"
        HTTP.Body.json(MailchimpContracts2.Ecommerce.Stores.PromoRules.PromoCodes.Request.Create.self)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.PromoCodes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/ecommerce/stores"
        \.storeId
        "promo-rules"
        \.promoRuleId
        "promo-codes"
        \.promoCodeId
        HTTP.Query.form(MailchimpContracts2.Ecommerce.Stores.PromoRules.PromoCodes.Request.GetQuery.self)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.PromoCodes.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "3.0/ecommerce/stores"
        \.storeId
        "promo-rules"
        \.promoRuleId
        "promo-codes"
        \.promoCodeId
        HTTP.Body.json(MailchimpContracts2.Ecommerce.Stores.PromoRules.PromoCodes.Request.Update.self)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.PromoCodes.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "3.0/ecommerce/stores"
        \.storeId
        "promo-rules"
        \.promoRuleId
        "promo-codes"
        \.promoCodeId
    }
}

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.PromoCodes {
    public enum Request {}
}

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.PromoCodes.Request {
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

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.PromoCodes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var id: String
        public var redemptionUrl: String
        public var createdAtForeign: String?
        public var enabled: Bool?
        public var updatedAtForeign: String?
        public var usageCount: Int64?

        public init(code: String, id: String, redemptionUrl: String, createdAtForeign: String? = nil, enabled: Bool? = nil, updatedAtForeign: String? = nil, usageCount: Int64? = nil) {
            self.code = code
            self.id = id
            self.redemptionUrl = redemptionUrl
            self.createdAtForeign = createdAtForeign
            self.enabled = enabled
            self.updatedAtForeign = updatedAtForeign
            self.usageCount = usageCount
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.PromoCodes.Request {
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

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.PromoCodes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var code: String?
        public var createdAtForeign: String?
        public var enabled: Bool?
        public var id: String?
        public var redemptionUrl: String?
        public var updatedAtForeign: String?
        public var usageCount: Int64?

        public init(
            code: String? = nil,
            createdAtForeign: String? = nil,
            enabled: Bool? = nil,
            id: String? = nil,
            redemptionUrl: String? = nil,
            updatedAtForeign: String? = nil,
            usageCount: Int64? = nil
        ) {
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

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.PromoCodes {
    public enum Reply {}
}

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.PromoCodes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts2.Ecommerce.Stores.PromoRules.PromoCodes.Reply.List.Links]?
        public var promoCodes: [Mailchimp.ECommercePromoCode]?
        public var storeId: String?
        public var totalItems: Int64?

        public init(
            links: [MailchimpContracts2.Ecommerce.Stores.PromoRules.PromoCodes.Reply.List.Links]? = nil,
            promoCodes: [Mailchimp.ECommercePromoCode]? = nil,
            storeId: String? = nil,
            totalItems: Int64? = nil
        ) {
            self.links = links
            self.promoCodes = promoCodes
            self.storeId = storeId
            self.totalItems = totalItems
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.PromoCodes.Reply.List.Links.Method {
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

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.PromoCodes.Reply.List.Links {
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

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.PromoCodes.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts2.Ecommerce.Stores.PromoRules.PromoCodes.Reply.List.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(
            href: String? = nil,
            method: MailchimpContracts2.Ecommerce.Stores.PromoRules.PromoCodes.Reply.List.Links.Method? = nil,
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
