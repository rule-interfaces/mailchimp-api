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

extension MailchimpContracts4.Reports {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Eepurl: Eepurl.Interface, Sendable {
        public protocol Interface {
            func list(campaignId: String, _ query: MailchimpContracts4.Reports.Eepurl.Request.ListQuery) async throws(Mailchimp.Failure) -> MailchimpContracts4.Reports.Eepurl.Reply.List
        }
    }
}

extension MailchimpContracts4.Reports.Eepurl: HTTP.Interface {}

extension MailchimpContracts4.Reports.Eepurl.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/reports"
        \.campaignId
        "eepurl"
        HTTP.Query.form(MailchimpContracts4.Reports.Eepurl.Request.ListQuery.self)
    }
}

extension MailchimpContracts4.Reports.Eepurl {
    public enum Request {}
}

extension MailchimpContracts4.Reports.Eepurl.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: Mailchimp.Joined<String>?
        public var excludeFields: Mailchimp.Joined<String>?

        public init(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) {
            self.fields = fields
            self.excludeFields = excludeFields
        }
    }
}

extension MailchimpContracts4.Reports.Eepurl {
    public enum Reply {}
}

extension MailchimpContracts4.Reports.Eepurl.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts4.Reports.Eepurl.Reply.List.Links]?
        public var campaignId: String?
        public var clicks: MailchimpContracts4.Reports.Eepurl.Reply.List.Clicks?
        public var eepurl: String?
        public var referrers: [MailchimpContracts4.Reports.Eepurl.Reply.List.Referrers]?
        public var totalItems: Int64?
        public var twitter: MailchimpContracts4.Reports.Eepurl.Reply.List.Twitter?

        public init(
            links: [MailchimpContracts4.Reports.Eepurl.Reply.List.Links]? = nil,
            campaignId: String? = nil,
            clicks: MailchimpContracts4.Reports.Eepurl.Reply.List.Clicks? = nil,
            eepurl: String? = nil,
            referrers: [MailchimpContracts4.Reports.Eepurl.Reply.List.Referrers]? = nil,
            totalItems: Int64? = nil,
            twitter: MailchimpContracts4.Reports.Eepurl.Reply.List.Twitter? = nil
        ) {
            self.links = links
            self.campaignId = campaignId
            self.clicks = clicks
            self.eepurl = eepurl
            self.referrers = referrers
            self.totalItems = totalItems
            self.twitter = twitter
        }
    }
}

extension MailchimpContracts4.Reports.Eepurl.Reply.List.Links.Method {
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

extension MailchimpContracts4.Reports.Eepurl.Reply.List.Links {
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

extension MailchimpContracts4.Reports.Eepurl.Reply.List.Clicks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Locations: Hashable, Sendable, JSON.Coded {
        public var country: String?
        public var region: String?

        public init(country: String? = nil, region: String? = nil) {
            self.country = country
            self.region = region
        }
    }
}

extension MailchimpContracts4.Reports.Eepurl.Reply.List.Twitter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Statuses: Hashable, Sendable, JSON.Coded {
        public var datetime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var isRetweet: Bool?
        public var screenName: String?
        public var status: String?
        public var statusId: String?

        public init(datetime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, isRetweet: Bool? = nil, screenName: String? = nil, status: String? = nil, statusId: String? = nil) {
            self.datetime = datetime
            self.isRetweet = isRetweet
            self.screenName = screenName
            self.status = status
            self.statusId = statusId
        }
    }
}

extension MailchimpContracts4.Reports.Eepurl.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts4.Reports.Eepurl.Reply.List.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: MailchimpContracts4.Reports.Eepurl.Reply.List.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension MailchimpContracts4.Reports.Eepurl.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Clicks: Hashable, Sendable, JSON.Coded {
        public var clicks: Int64?
        public var firstClick: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastClick: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var locations: [MailchimpContracts4.Reports.Eepurl.Reply.List.Clicks.Locations]?

        public init(
            clicks: Int64? = nil,
            firstClick: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastClick: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            locations: [MailchimpContracts4.Reports.Eepurl.Reply.List.Clicks.Locations]? = nil
        ) {
            self.clicks = clicks
            self.firstClick = firstClick
            self.lastClick = lastClick
            self.locations = locations
        }
    }
}

extension MailchimpContracts4.Reports.Eepurl.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Referrers: Hashable, Sendable, JSON.Coded {
        public var clicks: Int64?
        public var firstClick: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastClick: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var referrer: String?

        public init(clicks: Int64? = nil, firstClick: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, lastClick: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, referrer: String? = nil) {
            self.clicks = clicks
            self.firstClick = firstClick
            self.lastClick = lastClick
            self.referrer = referrer
        }
    }
}

extension MailchimpContracts4.Reports.Eepurl.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Twitter: Hashable, Sendable, JSON.Coded {
        public var firstTweet: String?
        public var lastTweet: String?
        public var retweets: Int64?
        public var statuses: [MailchimpContracts4.Reports.Eepurl.Reply.List.Twitter.Statuses]?
        public var tweets: Int64?

        public init(
            firstTweet: String? = nil,
            lastTweet: String? = nil,
            retweets: Int64? = nil,
            statuses: [MailchimpContracts4.Reports.Eepurl.Reply.List.Twitter.Statuses]? = nil,
            tweets: Int64? = nil
        ) {
            self.firstTweet = firstTweet
            self.lastTweet = lastTweet
            self.retweets = retweets
            self.statuses = statuses
            self.tweets = tweets
        }
    }
}
