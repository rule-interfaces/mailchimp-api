public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Mailchimp_Publications
public import Mailchimp_Types

extension MailchimpContracts1.ActivityFeed {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ChimpChatter: ChimpChatter.Interface, Sendable {
        public protocol Interface {
            func list(_ query: MailchimpContracts1.ActivityFeed.ChimpChatter.Request.ListQuery) async throws(Mailchimp.Failure) -> MailchimpContracts1.ActivityFeed.ChimpChatter.Reply.List
        }
    }
}

extension MailchimpContracts1.ActivityFeed.ChimpChatter: HTTP.Interface {}

extension MailchimpContracts1.ActivityFeed.ChimpChatter.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/activity-feed/chimp-chatter"
        HTTP.Query.form(MailchimpContracts1.ActivityFeed.ChimpChatter.Request.ListQuery.self)
    }
}

extension MailchimpContracts1.ActivityFeed.ChimpChatter {
    public enum Request {}
}

extension MailchimpContracts1.ActivityFeed.ChimpChatter.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var count: Int64?
        public var offset: Int64?

        public init(count: Int64? = nil, offset: Int64? = nil) {
            self.count = count
            self.offset = offset
        }
    }
}

extension MailchimpContracts1.ActivityFeed.ChimpChatter {
    public enum Reply {}
}

extension MailchimpContracts1.ActivityFeed.ChimpChatter.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts1.ActivityFeed.ChimpChatter.Reply.List.Links]?
        public var chimpChatter: [MailchimpContracts1.ActivityFeed.ChimpChatter.Reply.List.ChimpChatter]?
        public var totalItems: Int64?

        public init(
            links: [MailchimpContracts1.ActivityFeed.ChimpChatter.Reply.List.Links]? = nil,
            chimpChatter: [MailchimpContracts1.ActivityFeed.ChimpChatter.Reply.List.ChimpChatter]? = nil,
            totalItems: Int64? = nil
        ) {
            self.links = links
            self.chimpChatter = chimpChatter
            self.totalItems = totalItems
        }
    }
}

extension MailchimpContracts1.ActivityFeed.ChimpChatter.Reply.List.Links.Method {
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

extension MailchimpContracts1.ActivityFeed.ChimpChatter.Reply.List.Links {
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

extension MailchimpContracts1.ActivityFeed.ChimpChatter.Reply.List.ChimpChatter.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "lists:new-subscriber": .listsNewSubscriber
            case "lists:unsubscribes": .listsUnsubscribes
            case "lists:profile-updates": .listsProfileUpdates
            case "campaigns:facebook-likes": .campaignsFacebookLikes
            case "campaigns:forward-to-friend": .campaignsForwardToFriend
            case "lists:imports": .listsImports
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .listsNewSubscriber: "lists:new-subscriber"
        case .listsUnsubscribes: "lists:unsubscribes"
        case .listsProfileUpdates: "lists:profile-updates"
        case .campaignsFacebookLikes: "campaigns:facebook-likes"
        case .campaignsForwardToFriend: "campaigns:forward-to-friend"
        case .listsImports: "lists:imports"
        case .other(let value): value
        }
    }
}

extension MailchimpContracts1.ActivityFeed.ChimpChatter.Reply.List.ChimpChatter {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case listsNewSubscriber
        case listsUnsubscribes
        case listsProfileUpdates
        case campaignsFacebookLikes
        case campaignsForwardToFriend
        case listsImports
        case other(String)
    }
}

extension MailchimpContracts1.ActivityFeed.ChimpChatter.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts1.ActivityFeed.ChimpChatter.Reply.List.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts1.ActivityFeed.ChimpChatter.Reply.List.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension MailchimpContracts1.ActivityFeed.ChimpChatter.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChimpChatter: Hashable, Sendable, JSON.Coded {
        public var campaignId: String?
        public var listId: String?
        public var message: String?
        public var title: String?
        public var type: MailchimpContracts1.ActivityFeed.ChimpChatter.Reply.List.ChimpChatter.TypeValue?
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: String?

        public init(
            campaignId: String? = nil,
            listId: String? = nil,
            message: String? = nil,
            title: String? = nil,
            type: MailchimpContracts1.ActivityFeed.ChimpChatter.Reply.List.ChimpChatter.TypeValue? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: String? = nil
        ) {
            self.campaignId = campaignId
            self.listId = listId
            self.message = message
            self.title = title
            self.type = type
            self.updateTime = updateTime
            self.url = url
        }
    }
}
