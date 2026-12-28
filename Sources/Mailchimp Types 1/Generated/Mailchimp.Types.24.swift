import Coder_Macros
public import JSON
public import JSON_Macros
public import Mailchimp_Publications

extension Mailchimp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClickDetailMember: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [Mailchimp.ClickDetailMember.Links]?
        public var campaignId: String?
        public var clicks: Int64?
        public var contactStatus: String?
        public var emailAddress: String?
        public var emailId: String?
        public var listId: String?
        public var listIsActive: Bool?
        public var mergeFields: JSON?
        public var urlId: String?
        public var vip: Bool?

        public init(
            links: [Mailchimp.ClickDetailMember.Links]? = nil,
            campaignId: String? = nil,
            clicks: Int64? = nil,
            contactStatus: String? = nil,
            emailAddress: String? = nil,
            emailId: String? = nil,
            listId: String? = nil,
            listIsActive: Bool? = nil,
            mergeFields: JSON? = nil,
            urlId: String? = nil,
            vip: Bool? = nil
        ) {
            self.links = links
            self.campaignId = campaignId
            self.clicks = clicks
            self.contactStatus = contactStatus
            self.emailAddress = emailAddress
            self.emailId = emailId
            self.listId = listId
            self.listIsActive = listIsActive
            self.mergeFields = mergeFields
            self.urlId = urlId
            self.vip = vip
        }
    }
}

extension Mailchimp.ClickDetailMember.Links.Method {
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

extension Mailchimp.ClickDetailMember.Links {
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

extension Mailchimp.ClickDetailMember {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: Mailchimp.ClickDetailMember.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: Mailchimp.ClickDetailMember.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}
