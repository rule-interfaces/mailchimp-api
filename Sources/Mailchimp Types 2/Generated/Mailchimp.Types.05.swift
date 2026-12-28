import Coder_Macros
public import JSON
public import JSON_Macros
public import Mailchimp_Publications

extension Mailchimp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GrowthHistory: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [Mailchimp.GrowthHistory.Links]?
        public var cleaned: Int64?
        public var deleted: Int64?
        public var existing: Int64?
        public var imports: Int64?
        public var listId: String?
        public var month: String?
        public var optins: Int64?
        public var pending: Int64?
        public var reconfirm: Int64?
        public var subscribed: Int64?
        public var transactional: Int64?
        public var unsubscribed: Int64?

        public init(
            links: [Mailchimp.GrowthHistory.Links]? = nil,
            cleaned: Int64? = nil,
            deleted: Int64? = nil,
            existing: Int64? = nil,
            imports: Int64? = nil,
            listId: String? = nil,
            month: String? = nil,
            optins: Int64? = nil,
            pending: Int64? = nil,
            reconfirm: Int64? = nil,
            subscribed: Int64? = nil,
            transactional: Int64? = nil,
            unsubscribed: Int64? = nil
        ) {
            self.links = links
            self.cleaned = cleaned
            self.deleted = deleted
            self.existing = existing
            self.imports = imports
            self.listId = listId
            self.month = month
            self.optins = optins
            self.pending = pending
            self.reconfirm = reconfirm
            self.subscribed = subscribed
            self.transactional = transactional
            self.unsubscribed = unsubscribed
        }
    }
}

extension Mailchimp.GrowthHistory.Links.Method {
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

extension Mailchimp.GrowthHistory.Links {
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

extension Mailchimp.GrowthHistory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: Mailchimp.GrowthHistory.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: Mailchimp.GrowthHistory.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}
