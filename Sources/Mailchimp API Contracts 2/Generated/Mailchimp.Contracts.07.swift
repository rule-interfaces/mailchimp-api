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
public import Mailchimp
public import Mailchimp_API_Types

extension MailchimpContracts2.Ecommerce.Stores.Products {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Images: Images.Interface, Sendable {
        public protocol Interface {
            func list(
                storeId: String,
                productId: String,
                _ query: MailchimpContracts2.Ecommerce.Stores.Products.Images.Request.ListQuery
            ) async throws(Mailchimp.Failure) -> MailchimpContracts2.Ecommerce.Stores.Products.Images.Reply.List
            func create(
                storeId: String,
                productId: String,
                _ request: MailchimpContracts2.Ecommerce.Stores.Products.Images.Request.Create
            ) async throws(Mailchimp.Failure) -> MailchimpContracts2.Ecommerce.Stores.Products.Images.Reply.Create
            func get(
                storeId: String,
                productId: String,
                imageId: String,
                _ query: MailchimpContracts2.Ecommerce.Stores.Products.Images.Request.GetQuery
            ) async throws(Mailchimp.Failure) -> MailchimpContracts2.Ecommerce.Stores.Products.Images.Reply.Get
            func update(
                storeId: String,
                productId: String,
                imageId: String,
                _ request: MailchimpContracts2.Ecommerce.Stores.Products.Images.Request.Update
            ) async throws(Mailchimp.Failure) -> MailchimpContracts2.Ecommerce.Stores.Products.Images.Reply.Update
            func delete(storeId: String, productId: String, imageId: String) async throws(Mailchimp.Failure)
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Images: HTTP.Interface {}

extension MailchimpContracts2.Ecommerce.Stores.Products.Images.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/ecommerce/stores"
        \.storeId
        "products"
        \.productId
        "images"
        HTTP.Query.form(MailchimpContracts2.Ecommerce.Stores.Products.Images.Request.ListQuery.self)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Images.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "3.0/ecommerce/stores"
        \.storeId
        "products"
        \.productId
        "images"
        HTTP.Body.json(MailchimpContracts2.Ecommerce.Stores.Products.Images.Request.Create.self)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Images.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/ecommerce/stores"
        \.storeId
        "products"
        \.productId
        "images"
        \.imageId
        HTTP.Query.form(MailchimpContracts2.Ecommerce.Stores.Products.Images.Request.GetQuery.self)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Images.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "3.0/ecommerce/stores"
        \.storeId
        "products"
        \.productId
        "images"
        \.imageId
        HTTP.Body.json(MailchimpContracts2.Ecommerce.Stores.Products.Images.Request.Update.self)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Images.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "3.0/ecommerce/stores"
        \.storeId
        "products"
        \.productId
        "images"
        \.imageId
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Images {
    public enum Request {}
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Images.Request {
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

extension MailchimpContracts2.Ecommerce.Stores.Products.Images.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var url: String
        public var variantIds: [MailchimpContracts2.Ecommerce.Stores.Products.Images.Request.Create.VariantIds]?

        public init(id: String, url: String, variantIds: [MailchimpContracts2.Ecommerce.Stores.Products.Images.Request.Create.VariantIds]? = nil) {
            self.id = id
            self.url = url
            self.variantIds = variantIds
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Images.Request {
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

extension MailchimpContracts2.Ecommerce.Stores.Products.Images.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var url: String?
        public var variantIds: [MailchimpContracts2.Ecommerce.Stores.Products.Images.Request.Update.VariantIds]?

        public init(id: String? = nil, url: String? = nil, variantIds: [MailchimpContracts2.Ecommerce.Stores.Products.Images.Request.Update.VariantIds]? = nil) {
            self.id = id
            self.url = url
            self.variantIds = variantIds
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Images {
    public enum Reply {}
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Images.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts2.Ecommerce.Stores.Products.Images.Reply.List.Links]?
        public var images: [MailchimpContracts2.Ecommerce.Stores.Products.Images.Reply.List.Images]?
        public var productId: String?
        public var storeId: String?
        public var totalItems: Int64?

        public init(
            links: [MailchimpContracts2.Ecommerce.Stores.Products.Images.Reply.List.Links]? = nil,
            images: [MailchimpContracts2.Ecommerce.Stores.Products.Images.Reply.List.Images]? = nil,
            productId: String? = nil,
            storeId: String? = nil,
            totalItems: Int64? = nil
        ) {
            self.links = links
            self.images = images
            self.productId = productId
            self.storeId = storeId
            self.totalItems = totalItems
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Images.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts2.Ecommerce.Stores.Products.Images.Reply.Create.Links]?
        public var id: String?
        public var url: String?
        public var variantIds: [String]?

        public init(links: [MailchimpContracts2.Ecommerce.Stores.Products.Images.Reply.Create.Links]? = nil, id: String? = nil, url: String? = nil, variantIds: [String]? = nil) {
            self.links = links
            self.id = id
            self.url = url
            self.variantIds = variantIds
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Images.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts2.Ecommerce.Stores.Products.Images.Reply.Get.Links]?
        public var id: String?
        public var url: String?
        public var variantIds: [String]?

        public init(links: [MailchimpContracts2.Ecommerce.Stores.Products.Images.Reply.Get.Links]? = nil, id: String? = nil, url: String? = nil, variantIds: [String]? = nil) {
            self.links = links
            self.id = id
            self.url = url
            self.variantIds = variantIds
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Images.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts2.Ecommerce.Stores.Products.Images.Reply.Update.Links]?
        public var id: String?
        public var url: String?
        public var variantIds: [String]?

        public init(links: [MailchimpContracts2.Ecommerce.Stores.Products.Images.Reply.Update.Links]? = nil, id: String? = nil, url: String? = nil, variantIds: [String]? = nil) {
            self.links = links
            self.id = id
            self.url = url
            self.variantIds = variantIds
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Images.Reply.List.Links.Method {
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

extension MailchimpContracts2.Ecommerce.Stores.Products.Images.Reply.List.Links {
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

extension MailchimpContracts2.Ecommerce.Stores.Products.Images.Reply.List.Images.Links.Method {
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

extension MailchimpContracts2.Ecommerce.Stores.Products.Images.Reply.List.Images.Links {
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

extension MailchimpContracts2.Ecommerce.Stores.Products.Images.Reply.List.Images {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts2.Ecommerce.Stores.Products.Images.Reply.List.Images.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(
            href: String? = nil,
            method: MailchimpContracts2.Ecommerce.Stores.Products.Images.Reply.List.Images.Links.Method? = nil,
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

extension MailchimpContracts2.Ecommerce.Stores.Products.Images.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts2.Ecommerce.Stores.Products.Images.Reply.List.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(
            href: String? = nil,
            method: MailchimpContracts2.Ecommerce.Stores.Products.Images.Reply.List.Links.Method? = nil,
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

extension MailchimpContracts2.Ecommerce.Stores.Products.Images.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Images: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts2.Ecommerce.Stores.Products.Images.Reply.List.Images.Links]?
        public var id: String?
        public var url: String?
        public var variantIds: [String]?

        public init(links: [MailchimpContracts2.Ecommerce.Stores.Products.Images.Reply.List.Images.Links]? = nil, id: String? = nil, url: String? = nil, variantIds: [String]? = nil) {
            self.links = links
            self.id = id
            self.url = url
            self.variantIds = variantIds
        }
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Images.Request.Create.VariantIds {
    public static var coder: Mailchimp.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Images.Request.Create {
    public enum VariantIds: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Images.Reply.Create.Links.Method {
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

extension MailchimpContracts2.Ecommerce.Stores.Products.Images.Reply.Create.Links {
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

extension MailchimpContracts2.Ecommerce.Stores.Products.Images.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts2.Ecommerce.Stores.Products.Images.Reply.Create.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(
            href: String? = nil,
            method: MailchimpContracts2.Ecommerce.Stores.Products.Images.Reply.Create.Links.Method? = nil,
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

extension MailchimpContracts2.Ecommerce.Stores.Products.Images.Reply.Get.Links.Method {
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

extension MailchimpContracts2.Ecommerce.Stores.Products.Images.Reply.Get.Links {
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

extension MailchimpContracts2.Ecommerce.Stores.Products.Images.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts2.Ecommerce.Stores.Products.Images.Reply.Get.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(
            href: String? = nil,
            method: MailchimpContracts2.Ecommerce.Stores.Products.Images.Reply.Get.Links.Method? = nil,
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

extension MailchimpContracts2.Ecommerce.Stores.Products.Images.Request.Update.VariantIds {
    public static var coder: Mailchimp.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Images.Request.Update {
    public enum VariantIds: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension MailchimpContracts2.Ecommerce.Stores.Products.Images.Reply.Update.Links.Method {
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

extension MailchimpContracts2.Ecommerce.Stores.Products.Images.Reply.Update.Links {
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

extension MailchimpContracts2.Ecommerce.Stores.Products.Images.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts2.Ecommerce.Stores.Products.Images.Reply.Update.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(
            href: String? = nil,
            method: MailchimpContracts2.Ecommerce.Stores.Products.Images.Reply.Update.Links.Method? = nil,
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
