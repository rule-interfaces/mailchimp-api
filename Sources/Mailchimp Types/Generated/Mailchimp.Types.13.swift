public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Mailchimp_Publications

extension Mailchimp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SentTo: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [Mailchimp.SentTo.Links]?
        public var absplitGroup: Mailchimp.SentTo.AbsplitGroup?
        public var campaignId: String?
        public var emailAddress: String?
        public var emailId: String?
        public var gmtOffset: Int64?
        public var lastOpen: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var listId: String?
        public var listIsActive: Bool?
        public var mergeFields: JSON?
        public var openCount: Int64?
        public var status: Mailchimp.SentTo.Status?
        public var vip: Bool?

        public init(
            links: [Mailchimp.SentTo.Links]? = nil,
            absplitGroup: Mailchimp.SentTo.AbsplitGroup? = nil,
            campaignId: String? = nil,
            emailAddress: String? = nil,
            emailId: String? = nil,
            gmtOffset: Int64? = nil,
            lastOpen: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            listId: String? = nil,
            listIsActive: Bool? = nil,
            mergeFields: JSON? = nil,
            openCount: Int64? = nil,
            status: Mailchimp.SentTo.Status? = nil,
            vip: Bool? = nil
        ) {
            self.links = links
            self.absplitGroup = absplitGroup
            self.campaignId = campaignId
            self.emailAddress = emailAddress
            self.emailId = emailId
            self.gmtOffset = gmtOffset
            self.lastOpen = lastOpen
            self.listId = listId
            self.listIsActive = listIsActive
            self.mergeFields = mergeFields
            self.openCount = openCount
            self.status = status
            self.vip = vip
        }
    }
}

extension Mailchimp.SentTo.Links.Method {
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

extension Mailchimp.SentTo.Links {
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

extension Mailchimp.SentTo.AbsplitGroup {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "a": .a
            case "b": .b
            case "winner": .winner
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .a: "a"
        case .b: "b"
        case .winner: "winner"
        case .other(let value): value
        }
    }
}

extension Mailchimp.SentTo.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sent": .sent
            case "hard": .hard
            case "soft": .soft
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sent: "sent"
        case .hard: "hard"
        case .soft: "soft"
        case .other(let value): value
        }
    }
}

extension Mailchimp.SentTo {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: Mailchimp.SentTo.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: Mailchimp.SentTo.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension Mailchimp.SentTo {
    public enum AbsplitGroup: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case a
        case b
        case winner
        case other(String)
    }
}

extension Mailchimp.SentTo {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sent
        case hard
        case soft
        case other(String)
    }
}
