public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_1

extension MailchimpContracts2.Ecommerce.Stores {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PromoRules: PromoRules.Interface, Sendable {
        public protocol Interface {
            var promoCodes: MailchimpContracts2.Ecommerce.Stores.PromoRules.PromoCodes { get }
            func list(
                storeId: String,
                _ query: MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.ListQuery
            ) async throws(Mailchimp.Failure) -> MailchimpContracts2.Ecommerce.Stores.PromoRules.Reply.List
            func create(storeId: String, _ request: MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Create) async throws(Mailchimp.Failure) -> Mailchimp.ECommercePromoRule
            func get(storeId: String, promoRuleId: String, _ query: MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.GetQuery) async throws(Mailchimp.Failure) -> Mailchimp.ECommercePromoRule
            func update(storeId: String, promoRuleId: String, _ request: MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Update) async throws(Mailchimp.Failure) -> Mailchimp.ECommercePromoRule
            func delete(storeId: String, promoRuleId: String) async throws(Mailchimp.Failure)
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.PromoRules: HTTP.Interface {}

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/ecommerce/stores"
        \.storeId
        "promo-rules"
        HTTP.Query.form(MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.ListQuery.self)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "3.0/ecommerce/stores"
        \.storeId
        "promo-rules"
        HTTP.Body.json(MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Create.self)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/ecommerce/stores"
        \.storeId
        "promo-rules"
        \.promoRuleId
        HTTP.Query.form(MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.GetQuery.self)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "3.0/ecommerce/stores"
        \.storeId
        "promo-rules"
        \.promoRuleId
        HTTP.Body.json(MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Update.self)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "3.0/ecommerce/stores"
        \.storeId
        "promo-rules"
        \.promoRuleId
    }
}

extension MailchimpContracts2.Ecommerce.Stores.PromoRules {
    public enum Request {}
}

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.Request {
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

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var amount: MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Create.Amount
        public var description: String
        public var id: String
        public var target: MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Create.Target
        public var type: MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Create.TypeValue
        public var createdAtForeign: String?
        public var enabled: Bool?
        public var endsAt: MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Create.EndsAt?
        public var startsAt: MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Create.StartsAt?
        public var title: String?
        public var updatedAtForeign: String?

        public init(
            amount: MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Create.Amount,
            description: String,
            id: String,
            target: MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Create.Target,
            type: MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Create.TypeValue,
            createdAtForeign: String? = nil,
            enabled: Bool? = nil,
            endsAt: MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Create.EndsAt? = nil,
            startsAt: MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Create.StartsAt? = nil,
            title: String? = nil,
            updatedAtForeign: String? = nil
        ) {
            self.amount = amount
            self.description = description
            self.id = id
            self.target = target
            self.type = type
            self.createdAtForeign = createdAtForeign
            self.enabled = enabled
            self.endsAt = endsAt
            self.startsAt = startsAt
            self.title = title
            self.updatedAtForeign = updatedAtForeign
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.Request {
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

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var amount: MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Update.Amount?
        public var createdAtForeign: String?
        public var description: String?
        public var enabled: Bool?
        public var endsAt: MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Update.EndsAt?
        public var id: String?
        public var startsAt: MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Update.StartsAt?
        public var target: MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Update.Target?
        public var title: String?
        public var type: MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Update.TypeValue?
        public var updatedAtForeign: String?

        public init(
            amount: MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Update.Amount? = nil,
            createdAtForeign: String? = nil,
            description: String? = nil,
            enabled: Bool? = nil,
            endsAt: MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Update.EndsAt? = nil,
            id: String? = nil,
            startsAt: MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Update.StartsAt? = nil,
            target: MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Update.Target? = nil,
            title: String? = nil,
            type: MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Update.TypeValue? = nil,
            updatedAtForeign: String? = nil
        ) {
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

extension MailchimpContracts2.Ecommerce.Stores.PromoRules {
    public enum Reply {}
}

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts2.Ecommerce.Stores.PromoRules.Reply.List.Links]?
        public var promoRules: [Mailchimp.ECommercePromoRule]?
        public var storeId: String?
        public var totalItems: Int64?

        public init(
            links: [MailchimpContracts2.Ecommerce.Stores.PromoRules.Reply.List.Links]? = nil,
            promoRules: [Mailchimp.ECommercePromoRule]? = nil,
            storeId: String? = nil,
            totalItems: Int64? = nil
        ) {
            self.links = links
            self.promoRules = promoRules
            self.storeId = storeId
            self.totalItems = totalItems
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.Reply.List.Links.Method {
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

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.Reply.List.Links {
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

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts2.Ecommerce.Stores.PromoRules.Reply.List.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(
            href: String? = nil,
            method: MailchimpContracts2.Ecommerce.Stores.PromoRules.Reply.List.Links.Method? = nil,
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

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Create.Amount {
    public static var coder: Mailchimp.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Create.EndsAt.`Any` {
    public static var coder: Mailchimp.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .dateTime(try Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.coder.parse(json: json))
                    } catch {}
                }
                if json.isString {
                    do throws(JSON.Error) {
                        return .date(try Coder::Coder.Text<IETF.RFC.`3339`.FullDate>.coder.parse(json: json))
                    } catch {}
                }
                if json.isString {
                    do throws(JSON.Error) {
                        return .text(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString {
                    do throws(JSON.Error) {
                        return .text2(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString {
                    do throws(JSON.Error) {
                        return .text3(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString {
                    do throws(JSON.Error) {
                        return .text4(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .text5(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .dateTime(let value): try Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.coder.json(value)
                case .date(let value): try Coder::Coder.Text<IETF.RFC.`3339`.FullDate>.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .text2(let value): try String.coder.json(value)
                case .text3(let value): try String.coder.json(value)
                case .text4(let value): try String.coder.json(value)
                case .text5(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Create.EndsAt.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "0000-00-00": ._00000000
            case "0000-00-00 00:00:00": ._00000000000000
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._00000000: "0000-00-00"
        case ._00000000000000: "0000-00-00 00:00:00"
        case .other(let value): value
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Create.EndsAt {
    public static var coder: Mailchimp.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string(""), .string("0000-00-00"), .string("0000-00-00 00:00:00")].contains(json) {
                    return .choice(try MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Create.EndsAt.Choice.coder.parse(json: json))
                }
                if json.isString { return .any(try MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Create.EndsAt.`Any`.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Create.EndsAt.`Any`.coder.json(value)
                case .choice(let value): try MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Create.EndsAt.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Create.EndsAt {
    public enum `Any`: Hashable, Sendable, JSON.Coded {
        indirect case dateTime(Coder::Coder.Text<IETF.RFC.`3339`.DateTime>)
        indirect case date(Coder::Coder.Text<IETF.RFC.`3339`.FullDate>)
        indirect case text(String)
        indirect case text2(String)
        indirect case text3(String)
        indirect case text4(String)
        indirect case text5(String)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Create.EndsAt {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _00000000
        case _00000000000000
        case other(String)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Create.StartsAt.`Any` {
    public static var coder: Mailchimp.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .dateTime(try Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.coder.parse(json: json))
                    } catch {}
                }
                if json.isString {
                    do throws(JSON.Error) {
                        return .date(try Coder::Coder.Text<IETF.RFC.`3339`.FullDate>.coder.parse(json: json))
                    } catch {}
                }
                if json.isString {
                    do throws(JSON.Error) {
                        return .text(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString {
                    do throws(JSON.Error) {
                        return .text2(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString {
                    do throws(JSON.Error) {
                        return .text3(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString {
                    do throws(JSON.Error) {
                        return .text4(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .text5(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .dateTime(let value): try Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.coder.json(value)
                case .date(let value): try Coder::Coder.Text<IETF.RFC.`3339`.FullDate>.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .text2(let value): try String.coder.json(value)
                case .text3(let value): try String.coder.json(value)
                case .text4(let value): try String.coder.json(value)
                case .text5(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Create.StartsAt.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "0000-00-00": ._00000000
            case "0000-00-00 00:00:00": ._00000000000000
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._00000000: "0000-00-00"
        case ._00000000000000: "0000-00-00 00:00:00"
        case .other(let value): value
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Create.StartsAt {
    public static var coder: Mailchimp.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string(""), .string("0000-00-00"), .string("0000-00-00 00:00:00")].contains(json) {
                    return .choice(try MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Create.StartsAt.Choice.coder.parse(json: json))
                }
                if json.isString { return .any(try MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Create.StartsAt.`Any`.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Create.StartsAt.`Any`.coder.json(value)
                case .choice(let value): try MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Create.StartsAt.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Create.StartsAt {
    public enum `Any`: Hashable, Sendable, JSON.Coded {
        indirect case dateTime(Coder::Coder.Text<IETF.RFC.`3339`.DateTime>)
        indirect case date(Coder::Coder.Text<IETF.RFC.`3339`.FullDate>)
        indirect case text(String)
        indirect case text2(String)
        indirect case text3(String)
        indirect case text4(String)
        indirect case text5(String)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Create.StartsAt {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _00000000
        case _00000000000000
        case other(String)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Create.Target {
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

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Create.TypeValue {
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

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Create {
    public enum Amount: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Create {
    public enum EndsAt: Hashable, Sendable, JSON.Coded {
        indirect case any(MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Create.EndsAt.`Any`)
        indirect case choice(MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Create.EndsAt.Choice)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Create {
    public enum StartsAt: Hashable, Sendable, JSON.Coded {
        indirect case any(MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Create.StartsAt.`Any`)
        indirect case choice(MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Create.StartsAt.Choice)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Create {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case perItem
        case total
        case shipping
        case other(String)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixed
        case percentage
        case other(String)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Update.Amount {
    public static var coder: Mailchimp.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Update.EndsAt.`Any` {
    public static var coder: Mailchimp.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .dateTime(try Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.coder.parse(json: json))
                    } catch {}
                }
                if json.isString {
                    do throws(JSON.Error) {
                        return .date(try Coder::Coder.Text<IETF.RFC.`3339`.FullDate>.coder.parse(json: json))
                    } catch {}
                }
                if json.isString {
                    do throws(JSON.Error) {
                        return .text(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString {
                    do throws(JSON.Error) {
                        return .text2(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString {
                    do throws(JSON.Error) {
                        return .text3(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString {
                    do throws(JSON.Error) {
                        return .text4(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .text5(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .dateTime(let value): try Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.coder.json(value)
                case .date(let value): try Coder::Coder.Text<IETF.RFC.`3339`.FullDate>.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .text2(let value): try String.coder.json(value)
                case .text3(let value): try String.coder.json(value)
                case .text4(let value): try String.coder.json(value)
                case .text5(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Update.EndsAt.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "0000-00-00": ._00000000
            case "0000-00-00 00:00:00": ._00000000000000
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._00000000: "0000-00-00"
        case ._00000000000000: "0000-00-00 00:00:00"
        case .other(let value): value
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Update.EndsAt {
    public static var coder: Mailchimp.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string(""), .string("0000-00-00"), .string("0000-00-00 00:00:00")].contains(json) {
                    return .choice(try MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Update.EndsAt.Choice.coder.parse(json: json))
                }
                if json.isString { return .any(try MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Update.EndsAt.`Any`.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Update.EndsAt.`Any`.coder.json(value)
                case .choice(let value): try MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Update.EndsAt.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Update.EndsAt {
    public enum `Any`: Hashable, Sendable, JSON.Coded {
        indirect case dateTime(Coder::Coder.Text<IETF.RFC.`3339`.DateTime>)
        indirect case date(Coder::Coder.Text<IETF.RFC.`3339`.FullDate>)
        indirect case text(String)
        indirect case text2(String)
        indirect case text3(String)
        indirect case text4(String)
        indirect case text5(String)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Update.EndsAt {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _00000000
        case _00000000000000
        case other(String)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Update.StartsAt.`Any` {
    public static var coder: Mailchimp.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .dateTime(try Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.coder.parse(json: json))
                    } catch {}
                }
                if json.isString {
                    do throws(JSON.Error) {
                        return .date(try Coder::Coder.Text<IETF.RFC.`3339`.FullDate>.coder.parse(json: json))
                    } catch {}
                }
                if json.isString {
                    do throws(JSON.Error) {
                        return .text(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString {
                    do throws(JSON.Error) {
                        return .text2(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString {
                    do throws(JSON.Error) {
                        return .text3(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString {
                    do throws(JSON.Error) {
                        return .text4(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .text5(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .dateTime(let value): try Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.coder.json(value)
                case .date(let value): try Coder::Coder.Text<IETF.RFC.`3339`.FullDate>.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .text2(let value): try String.coder.json(value)
                case .text3(let value): try String.coder.json(value)
                case .text4(let value): try String.coder.json(value)
                case .text5(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Update.StartsAt.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "0000-00-00": ._00000000
            case "0000-00-00 00:00:00": ._00000000000000
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._00000000: "0000-00-00"
        case ._00000000000000: "0000-00-00 00:00:00"
        case .other(let value): value
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Update.StartsAt {
    public static var coder: Mailchimp.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string(""), .string("0000-00-00"), .string("0000-00-00 00:00:00")].contains(json) {
                    return .choice(try MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Update.StartsAt.Choice.coder.parse(json: json))
                }
                if json.isString { return .any(try MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Update.StartsAt.`Any`.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Update.StartsAt.`Any`.coder.json(value)
                case .choice(let value): try MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Update.StartsAt.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Update.StartsAt {
    public enum `Any`: Hashable, Sendable, JSON.Coded {
        indirect case dateTime(Coder::Coder.Text<IETF.RFC.`3339`.DateTime>)
        indirect case date(Coder::Coder.Text<IETF.RFC.`3339`.FullDate>)
        indirect case text(String)
        indirect case text2(String)
        indirect case text3(String)
        indirect case text4(String)
        indirect case text5(String)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Update.StartsAt {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _00000000
        case _00000000000000
        case other(String)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Update.Target {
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

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Update.TypeValue {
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

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Update {
    public enum Amount: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Update {
    public enum EndsAt: Hashable, Sendable, JSON.Coded {
        indirect case any(MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Update.EndsAt.`Any`)
        indirect case choice(MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Update.EndsAt.Choice)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Update {
    public enum StartsAt: Hashable, Sendable, JSON.Coded {
        indirect case any(MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Update.StartsAt.`Any`)
        indirect case choice(MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Update.StartsAt.Choice)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Update {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case perItem
        case total
        case shipping
        case other(String)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Update {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixed
        case percentage
        case other(String)
    }
}
