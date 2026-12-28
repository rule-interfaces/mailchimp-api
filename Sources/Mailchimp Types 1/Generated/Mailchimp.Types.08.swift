public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Mailchimp_Publications

extension Mailchimp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CampaignFeedback: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [Mailchimp.CampaignFeedback.Links]?
        public var blockId: Int64?
        public var campaignId: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdBy: String?
        public var feedbackId: Int64?
        public var isComplete: Bool?
        public var message: String?
        public var parentId: Int64?
        public var source: Mailchimp.CampaignFeedback.Source?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            links: [Mailchimp.CampaignFeedback.Links]? = nil,
            blockId: Int64? = nil,
            campaignId: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBy: String? = nil,
            feedbackId: Int64? = nil,
            isComplete: Bool? = nil,
            message: String? = nil,
            parentId: Int64? = nil,
            source: Mailchimp.CampaignFeedback.Source? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.links = links
            self.blockId = blockId
            self.campaignId = campaignId
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.feedbackId = feedbackId
            self.isComplete = isComplete
            self.message = message
            self.parentId = parentId
            self.source = source
            self.updatedAt = updatedAt
        }
    }
}

extension Mailchimp.CampaignFeedback.Links.Method {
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

extension Mailchimp.CampaignFeedback.Links {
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

extension Mailchimp.CampaignFeedback.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api": .api
            case "email": .email
            case "sms": .sms
            case "web": .web
            case "ios": .ios
            case "android": .android
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .api: "api"
        case .email: "email"
        case .sms: "sms"
        case .web: "web"
        case .ios: "ios"
        case .android: "android"
        case .other(let value): value
        }
    }
}

extension Mailchimp.CampaignFeedback {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: Mailchimp.CampaignFeedback.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: Mailchimp.CampaignFeedback.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension Mailchimp.CampaignFeedback {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case api
        case email
        case sms
        case web
        case ios
        case android
        case other(String)
    }
}
