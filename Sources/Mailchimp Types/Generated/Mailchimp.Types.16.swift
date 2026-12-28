public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Mailchimp_Publications

extension Mailchimp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SmsCampaign: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var webId: String?
        public var name: String?
        public var status: String?
        public var channel: String?
        public var listId: Int64?
        public var recipientCount: Int64?
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sendTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var isSendNow: Bool?
        public var folderId: String?
        public var segments: [Int64]?
        public var excludedSegments: [Int64]?
        public var campaignSegments: Mailchimp.SmsCampaign.CampaignSegments?
        @Named("_links")
        public var links: [Mailchimp.SmsCampaign.Links]?

        public init(
            id: String? = nil,
            webId: String? = nil,
            name: String? = nil,
            status: String? = nil,
            channel: String? = nil,
            listId: Int64? = nil,
            recipientCount: Int64? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sendTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            isSendNow: Bool? = nil,
            folderId: String? = nil,
            segments: [Int64]? = nil,
            excludedSegments: [Int64]? = nil,
            campaignSegments: Mailchimp.SmsCampaign.CampaignSegments? = nil,
            links: [Mailchimp.SmsCampaign.Links]? = nil
        ) {
            self.id = id
            self.webId = webId
            self.name = name
            self.status = status
            self.channel = channel
            self.listId = listId
            self.recipientCount = recipientCount
            self.createTime = createTime
            self.sendTime = sendTime
            self.updatedAt = updatedAt
            self.expireTime = expireTime
            self.isSendNow = isSendNow
            self.folderId = folderId
            self.segments = segments
            self.excludedSegments = excludedSegments
            self.campaignSegments = campaignSegments
            self.links = links
        }
    }
}

extension Mailchimp.SmsCampaign.CampaignSegments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Inclusions: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var type: String?

        public init(id: Int64? = nil, type: String? = nil) {
            self.id = id
            self.type = type
        }
    }
}

extension Mailchimp.SmsCampaign.CampaignSegments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Exclusions: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var type: String?

        public init(id: Int64? = nil, type: String? = nil) {
            self.id = id
            self.type = type
        }
    }
}

extension Mailchimp.SmsCampaign.Links.Method {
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

extension Mailchimp.SmsCampaign.Links {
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

extension Mailchimp.SmsCampaign {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CampaignSegments: Hashable, Sendable, JSON.Coded {
        public var inclusions: [Mailchimp.SmsCampaign.CampaignSegments.Inclusions]?
        public var exclusions: [Mailchimp.SmsCampaign.CampaignSegments.Exclusions]?

        public init(inclusions: [Mailchimp.SmsCampaign.CampaignSegments.Inclusions]? = nil, exclusions: [Mailchimp.SmsCampaign.CampaignSegments.Exclusions]? = nil) {
            self.inclusions = inclusions
            self.exclusions = exclusions
        }
    }
}

extension Mailchimp.SmsCampaign {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: Mailchimp.SmsCampaign.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: Mailchimp.SmsCampaign.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}
