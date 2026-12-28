import Coder_Macros
public import JSON
public import JSON_Macros
public import Mailchimp_Publications

extension Mailchimp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CampaignContent: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [Mailchimp.CampaignContent.Links]?
        public var archiveHtml: String?
        public var html: String?
        public var plainText: String?
        public var variateContents: [Mailchimp.CampaignContent.VariateContents]?

        public init(
            links: [Mailchimp.CampaignContent.Links]? = nil,
            archiveHtml: String? = nil,
            html: String? = nil,
            plainText: String? = nil,
            variateContents: [Mailchimp.CampaignContent.VariateContents]? = nil
        ) {
            self.links = links
            self.archiveHtml = archiveHtml
            self.html = html
            self.plainText = plainText
            self.variateContents = variateContents
        }
    }
}

extension Mailchimp.CampaignContent.Links.Method {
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

extension Mailchimp.CampaignContent.Links {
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

extension Mailchimp.CampaignContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: Mailchimp.CampaignContent.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: Mailchimp.CampaignContent.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension Mailchimp.CampaignContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VariateContents: Hashable, Sendable, JSON.Coded {
        public var contentLabel: String?
        public var html: String?
        public var plainText: String?

        public init(contentLabel: String? = nil, html: String? = nil, plainText: String? = nil) {
            self.contentLabel = contentLabel
            self.html = html
            self.plainText = plainText
        }
    }
}
