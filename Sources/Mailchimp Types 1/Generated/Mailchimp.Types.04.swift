import Coder_Macros
public import JSON
public import JSON_Macros
public import Mailchimp_Publications

extension Mailchimp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchWebhook: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [[Mailchimp.BatchWebhook.Links]]?
        public var enabled: Bool?
        public var id: String?
        public var signingEnabled: Bool?
        public var url: String?

        public init(links: [[Mailchimp.BatchWebhook.Links]]? = nil, enabled: Bool? = nil, id: String? = nil, signingEnabled: Bool? = nil, url: String? = nil) {
            self.links = links
            self.enabled = enabled
            self.id = id
            self.signingEnabled = signingEnabled
            self.url = url
        }
    }
}

extension Mailchimp.BatchWebhook.Links.Method {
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

extension Mailchimp.BatchWebhook.Links {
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

extension Mailchimp.BatchWebhook {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: Mailchimp.BatchWebhook.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: Mailchimp.BatchWebhook.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}
