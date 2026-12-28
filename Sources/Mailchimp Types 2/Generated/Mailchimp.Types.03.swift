public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Mailchimp_Publications

extension Mailchimp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LandingPage: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [Mailchimp.LandingPage.Links]?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdBySource: String?
        public var description: String?
        public var id: String?
        public var listId: String?
        public var name: String?
        public var publishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var status: Mailchimp.LandingPage.Status?
        public var storeId: String?
        public var templateId: Int64?
        public var title: String?
        public var tracking: Mailchimp.LandingPage.Tracking?
        public var unpublishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: String?
        public var webId: Int64?

        public init(
            links: [Mailchimp.LandingPage.Links]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBySource: String? = nil,
            description: String? = nil,
            id: String? = nil,
            listId: String? = nil,
            name: String? = nil,
            publishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            status: Mailchimp.LandingPage.Status? = nil,
            storeId: String? = nil,
            templateId: Int64? = nil,
            title: String? = nil,
            tracking: Mailchimp.LandingPage.Tracking? = nil,
            unpublishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: String? = nil,
            webId: Int64? = nil
        ) {
            self.links = links
            self.createdAt = createdAt
            self.createdBySource = createdBySource
            self.description = description
            self.id = id
            self.listId = listId
            self.name = name
            self.publishedAt = publishedAt
            self.status = status
            self.storeId = storeId
            self.templateId = templateId
            self.title = title
            self.tracking = tracking
            self.unpublishedAt = unpublishedAt
            self.updatedAt = updatedAt
            self.url = url
            self.webId = webId
        }
    }
}

extension Mailchimp.LandingPage.Links.Method {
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

extension Mailchimp.LandingPage.Links {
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

extension Mailchimp.LandingPage.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "published": .published
            case "unpublished": .unpublished
            case "draft": .draft
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .published: "published"
        case .unpublished: "unpublished"
        case .draft: "draft"
        case .other(let value): value
        }
    }
}

extension Mailchimp.LandingPage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: Mailchimp.LandingPage.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: Mailchimp.LandingPage.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension Mailchimp.LandingPage {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case published
        case unpublished
        case draft
        case other(String)
    }
}

extension Mailchimp.LandingPage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tracking: Hashable, Sendable, JSON.Coded {
        public var enableRestrictedDataProcessing: Bool?
        public var trackWithMailchimp: Bool?

        public init(enableRestrictedDataProcessing: Bool? = nil, trackWithMailchimp: Bool? = nil) {
            self.enableRestrictedDataProcessing = enableRestrictedDataProcessing
            self.trackWithMailchimp = trackWithMailchimp
        }
    }
}
