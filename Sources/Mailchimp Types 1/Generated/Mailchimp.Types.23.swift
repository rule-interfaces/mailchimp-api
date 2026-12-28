public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Mailchimp_Publications

extension Mailchimp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AbuseComplaint: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [Mailchimp.AbuseComplaint.Links]?
        public var campaignId: String?
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var emailAddress: String?
        public var emailId: String?
        public var id: Int64?
        public var listId: String?
        public var listIsActive: Bool?
        public var mergeFields: JSON?
        public var vip: Bool?

        public init(
            links: [Mailchimp.AbuseComplaint.Links]? = nil,
            campaignId: String? = nil,
            date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            emailAddress: String? = nil,
            emailId: String? = nil,
            id: Int64? = nil,
            listId: String? = nil,
            listIsActive: Bool? = nil,
            mergeFields: JSON? = nil,
            vip: Bool? = nil
        ) {
            self.links = links
            self.campaignId = campaignId
            self.date = date
            self.emailAddress = emailAddress
            self.emailId = emailId
            self.id = id
            self.listId = listId
            self.listIsActive = listIsActive
            self.mergeFields = mergeFields
            self.vip = vip
        }
    }
}

extension Mailchimp.AbuseComplaint.Links.Method {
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

extension Mailchimp.AbuseComplaint.Links {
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

extension Mailchimp.AbuseComplaint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: Mailchimp.AbuseComplaint.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: Mailchimp.AbuseComplaint.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}
