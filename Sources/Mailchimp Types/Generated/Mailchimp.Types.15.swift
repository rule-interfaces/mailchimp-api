import Coder_Macros
public import JSON
public import JSON_Macros
public import Mailchimp_Publications

extension Mailchimp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SmsCampaignContent: Hashable, Sendable, JSON.Coded {
        public var messageBody: String?
        public var estimatedSegments: Int64?
        public var mergeFields: [String]?
        public var media: [Mailchimp.SmsCampaignContent.Media]?
        public var source: Mailchimp.SmsCampaignContent.Source?
        public var properties: Mailchimp.SmsCampaignContent.Properties?
        @Named("_links")
        public var links: [Mailchimp.SmsCampaignContent.Links]?

        public init(
            messageBody: String? = nil,
            estimatedSegments: Int64? = nil,
            mergeFields: [String]? = nil,
            media: [Mailchimp.SmsCampaignContent.Media]? = nil,
            source: Mailchimp.SmsCampaignContent.Source? = nil,
            properties: Mailchimp.SmsCampaignContent.Properties? = nil,
            links: [Mailchimp.SmsCampaignContent.Links]? = nil
        ) {
            self.messageBody = messageBody
            self.estimatedSegments = estimatedSegments
            self.mergeFields = mergeFields
            self.media = media
            self.source = source
            self.properties = properties
            self.links = links
        }
    }
}

extension Mailchimp.SmsCampaignContent.Links.Method {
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

extension Mailchimp.SmsCampaignContent.Links {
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

extension Mailchimp.SmsCampaignContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Media: Hashable, Sendable, JSON.Coded {
        public var url: String?

        public init(url: String? = nil) {
            self.url = url
        }
    }
}

extension Mailchimp.SmsCampaignContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Source: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?

        public init(type: String? = nil, id: String? = nil) {
            self.type = type
            self.id = id
        }
    }
}

extension Mailchimp.SmsCampaignContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Properties: Hashable, Sendable, JSON.Coded {
        public var contentType: String?
        public var sender: String?
        public var optoutMessageLanguage: String?

        public init(contentType: String? = nil, sender: String? = nil, optoutMessageLanguage: String? = nil) {
            self.contentType = contentType
            self.sender = sender
            self.optoutMessageLanguage = optoutMessageLanguage
        }
    }
}

extension Mailchimp.SmsCampaignContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: Mailchimp.SmsCampaignContent.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: Mailchimp.SmsCampaignContent.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}
