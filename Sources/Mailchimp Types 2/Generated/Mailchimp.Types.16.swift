public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Mailchimp_Publications

extension Mailchimp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LandingPageReport: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [Mailchimp.LandingPageReport.Links]?
        public var clicks: Int64?
        public var conversionRate: Double?
        public var ecommerce: Mailchimp.LandingPageReport.Ecommerce?
        public var id: String?
        public var listId: String?
        public var listName: String?
        public var name: String?
        public var publishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var signupTags: [Mailchimp.LandingPageReport.SignupTags]?
        public var status: String?
        public var subscribes: Int64?
        public var timeseries: Mailchimp.LandingPageReport.Timeseries?
        public var title: String?
        public var uniqueVisits: Int64?
        public var unpublishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: String?
        public var visits: Int64?
        public var webId: Int64?

        public init(
            links: [Mailchimp.LandingPageReport.Links]? = nil,
            clicks: Int64? = nil,
            conversionRate: Double? = nil,
            ecommerce: Mailchimp.LandingPageReport.Ecommerce? = nil,
            id: String? = nil,
            listId: String? = nil,
            listName: String? = nil,
            name: String? = nil,
            publishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            signupTags: [Mailchimp.LandingPageReport.SignupTags]? = nil,
            status: String? = nil,
            subscribes: Int64? = nil,
            timeseries: Mailchimp.LandingPageReport.Timeseries? = nil,
            title: String? = nil,
            uniqueVisits: Int64? = nil,
            unpublishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: String? = nil,
            visits: Int64? = nil,
            webId: Int64? = nil
        ) {
            self.links = links
            self.clicks = clicks
            self.conversionRate = conversionRate
            self.ecommerce = ecommerce
            self.id = id
            self.listId = listId
            self.listName = listName
            self.name = name
            self.publishedAt = publishedAt
            self.signupTags = signupTags
            self.status = status
            self.subscribes = subscribes
            self.timeseries = timeseries
            self.title = title
            self.uniqueVisits = uniqueVisits
            self.unpublishedAt = unpublishedAt
            self.url = url
            self.visits = visits
            self.webId = webId
        }
    }
}

extension Mailchimp.LandingPageReport.Links.Method {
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

extension Mailchimp.LandingPageReport.Links {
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

extension Mailchimp.LandingPageReport.Timeseries.DailyStats {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Clicks: Hashable, Sendable, JSON.Coded {
        public var date: String?
        public var val: Int64?

        public init(date: String? = nil, val: Int64? = nil) {
            self.date = date
            self.val = val
        }
    }
}

extension Mailchimp.LandingPageReport.Timeseries.DailyStats {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UniqueVisits: Hashable, Sendable, JSON.Coded {
        public var date: String?
        public var val: Int64?

        public init(date: String? = nil, val: Int64? = nil) {
            self.date = date
            self.val = val
        }
    }
}

extension Mailchimp.LandingPageReport.Timeseries.DailyStats {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Visits: Hashable, Sendable, JSON.Coded {
        public var date: String?
        public var val: Int64?

        public init(date: String? = nil, val: Int64? = nil) {
            self.date = date
            self.val = val
        }
    }
}

extension Mailchimp.LandingPageReport.Timeseries.WeeklyStats {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Clicks: Hashable, Sendable, JSON.Coded {
        public var date: String?
        public var val: Int64?

        public init(date: String? = nil, val: Int64? = nil) {
            self.date = date
            self.val = val
        }
    }
}

extension Mailchimp.LandingPageReport.Timeseries.WeeklyStats {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UniqueVisits: Hashable, Sendable, JSON.Coded {
        public var date: String?
        public var val: Int64?

        public init(date: String? = nil, val: Int64? = nil) {
            self.date = date
            self.val = val
        }
    }
}

extension Mailchimp.LandingPageReport.Timeseries.WeeklyStats {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Visits: Hashable, Sendable, JSON.Coded {
        public var date: String?
        public var val: Int64?

        public init(date: String? = nil, val: Int64? = nil) {
            self.date = date
            self.val = val
        }
    }
}

extension Mailchimp.LandingPageReport.Timeseries {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DailyStats: Hashable, Sendable, JSON.Coded {
        public var clicks: [Mailchimp.LandingPageReport.Timeseries.DailyStats.Clicks]?
        public var uniqueVisits: [Mailchimp.LandingPageReport.Timeseries.DailyStats.UniqueVisits]?
        public var visits: [Mailchimp.LandingPageReport.Timeseries.DailyStats.Visits]?

        public init(
            clicks: [Mailchimp.LandingPageReport.Timeseries.DailyStats.Clicks]? = nil,
            uniqueVisits: [Mailchimp.LandingPageReport.Timeseries.DailyStats.UniqueVisits]? = nil,
            visits: [Mailchimp.LandingPageReport.Timeseries.DailyStats.Visits]? = nil
        ) {
            self.clicks = clicks
            self.uniqueVisits = uniqueVisits
            self.visits = visits
        }
    }
}

extension Mailchimp.LandingPageReport.Timeseries {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WeeklyStats: Hashable, Sendable, JSON.Coded {
        public var clicks: [Mailchimp.LandingPageReport.Timeseries.WeeklyStats.Clicks]?
        public var uniqueVisits: [Mailchimp.LandingPageReport.Timeseries.WeeklyStats.UniqueVisits]?
        public var visits: [Mailchimp.LandingPageReport.Timeseries.WeeklyStats.Visits]?

        public init(
            clicks: [Mailchimp.LandingPageReport.Timeseries.WeeklyStats.Clicks]? = nil,
            uniqueVisits: [Mailchimp.LandingPageReport.Timeseries.WeeklyStats.UniqueVisits]? = nil,
            visits: [Mailchimp.LandingPageReport.Timeseries.WeeklyStats.Visits]? = nil
        ) {
            self.clicks = clicks
            self.uniqueVisits = uniqueVisits
            self.visits = visits
        }
    }
}

extension Mailchimp.LandingPageReport {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: Mailchimp.LandingPageReport.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: Mailchimp.LandingPageReport.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension Mailchimp.LandingPageReport {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ecommerce: Hashable, Sendable, JSON.Coded {
        public var averageOrderRevenue: Double?
        public var currencyCode: String?
        public var totalOrders: Int64?
        public var totalRevenue: Double?

        public init(averageOrderRevenue: Double? = nil, currencyCode: String? = nil, totalOrders: Int64? = nil, totalRevenue: Double? = nil) {
            self.averageOrderRevenue = averageOrderRevenue
            self.currencyCode = currencyCode
            self.totalOrders = totalOrders
            self.totalRevenue = totalRevenue
        }
    }
}

extension Mailchimp.LandingPageReport {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignupTags: Hashable, Sendable, JSON.Coded {
        public var tagId: Int64?
        public var tagName: String?

        public init(tagId: Int64? = nil, tagName: String? = nil) {
            self.tagId = tagId
            self.tagName = tagName
        }
    }
}

extension Mailchimp.LandingPageReport {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Timeseries: Hashable, Sendable, JSON.Coded {
        public var dailyStats: Mailchimp.LandingPageReport.Timeseries.DailyStats?
        public var weeklyStats: Mailchimp.LandingPageReport.Timeseries.WeeklyStats?

        public init(dailyStats: Mailchimp.LandingPageReport.Timeseries.DailyStats? = nil, weeklyStats: Mailchimp.LandingPageReport.Timeseries.WeeklyStats? = nil) {
            self.dailyStats = dailyStats
            self.weeklyStats = weeklyStats
        }
    }
}
