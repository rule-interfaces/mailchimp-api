public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Mailchimp_Publications

extension Mailchimp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailActivity: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [Mailchimp.EmailActivity.Links]?
        public var activity: [Mailchimp.EmailActivity.Activity]?
        public var campaignId: String?
        public var emailAddress: String?
        public var emailId: String?
        public var listId: String?
        public var listIsActive: Bool?

        public init(
            links: [Mailchimp.EmailActivity.Links]? = nil,
            activity: [Mailchimp.EmailActivity.Activity]? = nil,
            campaignId: String? = nil,
            emailAddress: String? = nil,
            emailId: String? = nil,
            listId: String? = nil,
            listIsActive: Bool? = nil
        ) {
            self.links = links
            self.activity = activity
            self.campaignId = campaignId
            self.emailAddress = emailAddress
            self.emailId = emailId
            self.listId = listId
            self.listIsActive = listIsActive
        }
    }
}

extension Mailchimp.EmailActivity.Links.Method {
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

extension Mailchimp.EmailActivity.Links {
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

extension Mailchimp.EmailActivity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: Mailchimp.EmailActivity.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: Mailchimp.EmailActivity.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension Mailchimp.EmailActivity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Activity: Hashable, Sendable, JSON.Coded {
        public var action: String?
        public var ip: String?
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var type: String?
        public var url: String?

        public init(action: String? = nil, ip: String? = nil, timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, type: String? = nil, url: String? = nil) {
            self.action = action
            self.ip = ip
            self.timestamp = timestamp
            self.type = type
            self.url = url
        }
    }
}
