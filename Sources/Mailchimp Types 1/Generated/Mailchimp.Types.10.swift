public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Mailchimp_Publications

extension Mailchimp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectedSite: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [Mailchimp.ConnectedSite.Links]?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var domain: String?
        public var foreignId: String?
        public var isPixelEnabled: Bool?
        public var listId: String?
        public var platform: String?
        public var siteScript: Mailchimp.ConnectedSite.SiteScript?
        public var storeId: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            links: [Mailchimp.ConnectedSite.Links]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            domain: String? = nil,
            foreignId: String? = nil,
            isPixelEnabled: Bool? = nil,
            listId: String? = nil,
            platform: String? = nil,
            siteScript: Mailchimp.ConnectedSite.SiteScript? = nil,
            storeId: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.links = links
            self.createdAt = createdAt
            self.domain = domain
            self.foreignId = foreignId
            self.isPixelEnabled = isPixelEnabled
            self.listId = listId
            self.platform = platform
            self.siteScript = siteScript
            self.storeId = storeId
            self.updatedAt = updatedAt
        }
    }
}

extension Mailchimp.ConnectedSite.Links.Method {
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

extension Mailchimp.ConnectedSite.Links {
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

extension Mailchimp.ConnectedSite {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: Mailchimp.ConnectedSite.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: Mailchimp.ConnectedSite.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension Mailchimp.ConnectedSite {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SiteScript: Hashable, Sendable, JSON.Coded {
        public var fragment: String?
        public var url: String?

        public init(fragment: String? = nil, url: String? = nil) {
            self.fragment = fragment
            self.url = url
        }
    }
}
