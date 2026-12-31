public import JSON
public import JSON_Macros
public import Mailchimp

extension Mailchimp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EcommerceStoresOrdersPost: Hashable, Sendable, JSON.Coded {
        public var id: Mailchimp.EcommerceStoresOrdersPost.Id
        public var title: String
        public var variants: [Mailchimp.EcommerceStoresOrdersPost.Variants]
        public var description: String?
        public var handle: String?
        public var imageUrl: String?
        public var images: [Mailchimp.EcommerceStoresOrdersPost.Images]?
        public var publishedAtForeign: String?
        public var type: String?
        public var url: String?
        public var vendor: String?

        public init(
            id: Mailchimp.EcommerceStoresOrdersPost.Id,
            title: String,
            variants: [Mailchimp.EcommerceStoresOrdersPost.Variants],
            description: String? = nil,
            handle: String? = nil,
            imageUrl: String? = nil,
            images: [Mailchimp.EcommerceStoresOrdersPost.Images]? = nil,
            publishedAtForeign: String? = nil,
            type: String? = nil,
            url: String? = nil,
            vendor: String? = nil
        ) {
            self.id = id
            self.title = title
            self.variants = variants
            self.description = description
            self.handle = handle
            self.imageUrl = imageUrl
            self.images = images
            self.publishedAtForeign = publishedAtForeign
            self.type = type
            self.url = url
            self.vendor = vendor
        }
    }
}

extension Mailchimp.EcommerceStoresOrdersPost.Id {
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

extension Mailchimp.EcommerceStoresOrdersPost.Images.VariantIds {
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

extension Mailchimp.EcommerceStoresOrdersPost.Images {
    public enum VariantIds: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension Mailchimp.EcommerceStoresOrdersPost.Variants.Id {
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

extension Mailchimp.EcommerceStoresOrdersPost.Variants.Price {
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

extension Mailchimp.EcommerceStoresOrdersPost.Variants {
    public enum Id: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension Mailchimp.EcommerceStoresOrdersPost.Variants {
    public enum Price: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension Mailchimp.EcommerceStoresOrdersPost {
    public enum Id: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension Mailchimp.EcommerceStoresOrdersPost {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Images: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var url: String
        public var variantIds: [Mailchimp.EcommerceStoresOrdersPost.Images.VariantIds]?

        public init(id: String, url: String, variantIds: [Mailchimp.EcommerceStoresOrdersPost.Images.VariantIds]? = nil) {
            self.id = id
            self.url = url
            self.variantIds = variantIds
        }
    }
}

extension Mailchimp.EcommerceStoresOrdersPost {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Variants: Hashable, Sendable, JSON.Coded {
        public var id: Mailchimp.EcommerceStoresOrdersPost.Variants.Id
        public var title: String
        public var backorders: String?
        public var imageUrl: String?
        public var inventoryQuantity: Int64?
        public var price: Mailchimp.EcommerceStoresOrdersPost.Variants.Price?
        public var sku: String?
        public var url: String?
        public var visibility: String?

        public init(
            id: Mailchimp.EcommerceStoresOrdersPost.Variants.Id,
            title: String,
            backorders: String? = nil,
            imageUrl: String? = nil,
            inventoryQuantity: Int64? = nil,
            price: Mailchimp.EcommerceStoresOrdersPost.Variants.Price? = nil,
            sku: String? = nil,
            url: String? = nil,
            visibility: String? = nil
        ) {
            self.id = id
            self.title = title
            self.backorders = backorders
            self.imageUrl = imageUrl
            self.inventoryQuantity = inventoryQuantity
            self.price = price
            self.sku = sku
            self.url = url
            self.visibility = visibility
        }
    }
}
