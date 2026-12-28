public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Mailchimp_Publications

extension Mailchimp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CampaignReport: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [Mailchimp.CampaignReport.Links]?
        public var abSplit: Mailchimp.CampaignReport.AbSplit?
        public var abuseReports: Int64?
        public var bounces: Mailchimp.CampaignReport.Bounces?
        public var campaignTitle: String?
        public var clicks: Mailchimp.CampaignReport.Clicks?
        public var deliveryStatus: Mailchimp.CampaignReport.DeliveryStatus?
        public var ecommerce: Mailchimp.CampaignReport.Ecommerce?
        public var emailsSent: Int64?
        public var facebookLikes: Mailchimp.CampaignReport.FacebookLikes?
        public var forwards: Mailchimp.CampaignReport.Forwards?
        public var id: String?
        public var industryStats: Mailchimp.CampaignReport.IndustryStats?
        public var listId: String?
        public var listIsActive: Bool?
        public var listName: String?
        public var listStats: Mailchimp.CampaignReport.ListStats?
        public var opens: Mailchimp.CampaignReport.Opens?
        public var previewText: String?
        public var rssLastSend: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sendTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var shareReport: Mailchimp.CampaignReport.ShareReport?
        public var subjectLine: String?
        public var timeseries: [Mailchimp.CampaignReport.Timeseries]?
        public var timewarp: [Mailchimp.CampaignReport.Timewarp]?
        public var type: String?
        public var unsubscribed: Int64?

        @inline(never)
        public init(
            links: [Mailchimp.CampaignReport.Links]? = nil,
            abSplit: Mailchimp.CampaignReport.AbSplit? = nil,
            abuseReports: Int64? = nil,
            bounces: Mailchimp.CampaignReport.Bounces? = nil,
            campaignTitle: String? = nil,
            clicks: Mailchimp.CampaignReport.Clicks? = nil,
            deliveryStatus: Mailchimp.CampaignReport.DeliveryStatus? = nil,
            ecommerce: Mailchimp.CampaignReport.Ecommerce? = nil,
            emailsSent: Int64? = nil,
            facebookLikes: Mailchimp.CampaignReport.FacebookLikes? = nil,
            forwards: Mailchimp.CampaignReport.Forwards? = nil,
            id: String? = nil,
            industryStats: Mailchimp.CampaignReport.IndustryStats? = nil,
            listId: String? = nil,
            listIsActive: Bool? = nil,
            listName: String? = nil,
            listStats: Mailchimp.CampaignReport.ListStats? = nil,
            opens: Mailchimp.CampaignReport.Opens? = nil,
            previewText: String? = nil,
            rssLastSend: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sendTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            shareReport: Mailchimp.CampaignReport.ShareReport? = nil,
            subjectLine: String? = nil,
            timeseries: [Mailchimp.CampaignReport.Timeseries]? = nil,
            timewarp: [Mailchimp.CampaignReport.Timewarp]? = nil,
            type: String? = nil,
            unsubscribed: Int64? = nil
        ) {
            self.links = links
            self.abSplit = abSplit
            self.abuseReports = abuseReports
            self.bounces = bounces
            self.campaignTitle = campaignTitle
            self.clicks = clicks
            self.deliveryStatus = deliveryStatus
            self.ecommerce = ecommerce
            self.emailsSent = emailsSent
            self.facebookLikes = facebookLikes
            self.forwards = forwards
            self.id = id
            self.industryStats = industryStats
            self.listId = listId
            self.listIsActive = listIsActive
            self.listName = listName
            self.listStats = listStats
            self.opens = opens
            self.previewText = previewText
            self.rssLastSend = rssLastSend
            self.sendTime = sendTime
            self.shareReport = shareReport
            self.subjectLine = subjectLine
            self.timeseries = timeseries
            self.timewarp = timewarp
            self.type = type
            self.unsubscribed = unsubscribed
        }
    }
}

extension Mailchimp.CampaignReport.Links.Method {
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

extension Mailchimp.CampaignReport.Links {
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

extension Mailchimp.CampaignReport.AbSplit {
    @Coded(keys: .snake, nulls: .omitted)
    public struct A: Hashable, Sendable, JSON.Coded {
        public var abuseReports: Int64?
        public var bounces: Int64?
        public var forwards: Int64?
        public var forwardsOpens: Int64?
        public var lastOpen: String?
        public var opens: Int64?
        public var recipientClicks: Int64?
        public var uniqueOpens: Int64?
        public var unsubs: Int64?

        public init(
            abuseReports: Int64? = nil,
            bounces: Int64? = nil,
            forwards: Int64? = nil,
            forwardsOpens: Int64? = nil,
            lastOpen: String? = nil,
            opens: Int64? = nil,
            recipientClicks: Int64? = nil,
            uniqueOpens: Int64? = nil,
            unsubs: Int64? = nil
        ) {
            self.abuseReports = abuseReports
            self.bounces = bounces
            self.forwards = forwards
            self.forwardsOpens = forwardsOpens
            self.lastOpen = lastOpen
            self.opens = opens
            self.recipientClicks = recipientClicks
            self.uniqueOpens = uniqueOpens
            self.unsubs = unsubs
        }
    }
}

extension Mailchimp.CampaignReport.AbSplit {
    @Coded(keys: .snake, nulls: .omitted)
    public struct B: Hashable, Sendable, JSON.Coded {
        public var abuseReports: Int64?
        public var bounces: Int64?
        public var forwards: Int64?
        public var forwardsOpens: Int64?
        public var lastOpen: String?
        public var opens: Int64?
        public var recipientClicks: Int64?
        public var uniqueOpens: Int64?
        public var unsubs: Int64?

        public init(
            abuseReports: Int64? = nil,
            bounces: Int64? = nil,
            forwards: Int64? = nil,
            forwardsOpens: Int64? = nil,
            lastOpen: String? = nil,
            opens: Int64? = nil,
            recipientClicks: Int64? = nil,
            uniqueOpens: Int64? = nil,
            unsubs: Int64? = nil
        ) {
            self.abuseReports = abuseReports
            self.bounces = bounces
            self.forwards = forwards
            self.forwardsOpens = forwardsOpens
            self.lastOpen = lastOpen
            self.opens = opens
            self.recipientClicks = recipientClicks
            self.uniqueOpens = uniqueOpens
            self.unsubs = unsubs
        }
    }
}

extension Mailchimp.CampaignReport.DeliveryStatus.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "delivering": .delivering
            case "delivered": .delivered
            case "canceling": .canceling
            case "canceled": .canceled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .delivering: "delivering"
        case .delivered: "delivered"
        case .canceling: "canceling"
        case .canceled: "canceled"
        case .other(let value): value
        }
    }
}

extension Mailchimp.CampaignReport.DeliveryStatus {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case delivering
        case delivered
        case canceling
        case canceled
        case other(String)
    }
}

extension Mailchimp.CampaignReport {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: Mailchimp.CampaignReport.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: Mailchimp.CampaignReport.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension Mailchimp.CampaignReport {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AbSplit: Hashable, Sendable, JSON.Coded {
        public var a: Mailchimp.CampaignReport.AbSplit.A?
        public var b: Mailchimp.CampaignReport.AbSplit.B?

        public init(a: Mailchimp.CampaignReport.AbSplit.A? = nil, b: Mailchimp.CampaignReport.AbSplit.B? = nil) {
            self.a = a
            self.b = b
        }
    }
}

extension Mailchimp.CampaignReport {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Bounces: Hashable, Sendable, JSON.Coded {
        public var hardBounces: Int64?
        public var softBounces: Int64?
        public var syntaxErrors: Int64?

        public init(hardBounces: Int64? = nil, softBounces: Int64? = nil, syntaxErrors: Int64? = nil) {
            self.hardBounces = hardBounces
            self.softBounces = softBounces
            self.syntaxErrors = syntaxErrors
        }
    }
}

extension Mailchimp.CampaignReport {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Clicks: Hashable, Sendable, JSON.Coded {
        public var clickRate: Double?
        public var clicksTotal: Int64?
        public var lastClick: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var uniqueClicks: Int64?
        public var uniqueSubscriberClicks: Int64?

        public init(
            clickRate: Double? = nil,
            clicksTotal: Int64? = nil,
            lastClick: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            uniqueClicks: Int64? = nil,
            uniqueSubscriberClicks: Int64? = nil
        ) {
            self.clickRate = clickRate
            self.clicksTotal = clicksTotal
            self.lastClick = lastClick
            self.uniqueClicks = uniqueClicks
            self.uniqueSubscriberClicks = uniqueSubscriberClicks
        }
    }
}

extension Mailchimp.CampaignReport {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeliveryStatus: Hashable, Sendable, JSON.Coded {
        public var canCancel: Bool?
        public var emailsCanceled: Int64?
        public var emailsSent: Int64?
        public var enabled: Bool?
        public var status: Mailchimp.CampaignReport.DeliveryStatus.Status?

        public init(canCancel: Bool? = nil, emailsCanceled: Int64? = nil, emailsSent: Int64? = nil, enabled: Bool? = nil, status: Mailchimp.CampaignReport.DeliveryStatus.Status? = nil) {
            self.canCancel = canCancel
            self.emailsCanceled = emailsCanceled
            self.emailsSent = emailsSent
            self.enabled = enabled
            self.status = status
        }
    }
}

extension Mailchimp.CampaignReport {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ecommerce: Hashable, Sendable, JSON.Coded {
        public var currencyCode: String?
        public var totalOrders: Int64?
        public var totalRevenue: Double?
        public var totalSpent: Double?

        public init(currencyCode: String? = nil, totalOrders: Int64? = nil, totalRevenue: Double? = nil, totalSpent: Double? = nil) {
            self.currencyCode = currencyCode
            self.totalOrders = totalOrders
            self.totalRevenue = totalRevenue
            self.totalSpent = totalSpent
        }
    }
}

extension Mailchimp.CampaignReport {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FacebookLikes: Hashable, Sendable, JSON.Coded {
        public var facebookLikes: Int64?
        public var recipientLikes: Int64?
        public var uniqueLikes: Int64?

        public init(facebookLikes: Int64? = nil, recipientLikes: Int64? = nil, uniqueLikes: Int64? = nil) {
            self.facebookLikes = facebookLikes
            self.recipientLikes = recipientLikes
            self.uniqueLikes = uniqueLikes
        }
    }
}

extension Mailchimp.CampaignReport {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Forwards: Hashable, Sendable, JSON.Coded {
        public var forwardsCount: Int64?
        public var forwardsOpens: Int64?

        public init(forwardsCount: Int64? = nil, forwardsOpens: Int64? = nil) {
            self.forwardsCount = forwardsCount
            self.forwardsOpens = forwardsOpens
        }
    }
}

extension Mailchimp.CampaignReport {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndustryStats: Hashable, Sendable, JSON.Coded {
        public var abuseRate: Double?
        public var bounceRate: Double?
        public var clickRate: Double?
        public var openRate: Double?
        public var type: String?
        public var unopenRate: Double?
        public var unsubRate: Double?

        public init(abuseRate: Double? = nil, bounceRate: Double? = nil, clickRate: Double? = nil, openRate: Double? = nil, type: String? = nil, unopenRate: Double? = nil, unsubRate: Double? = nil) {
            self.abuseRate = abuseRate
            self.bounceRate = bounceRate
            self.clickRate = clickRate
            self.openRate = openRate
            self.type = type
            self.unopenRate = unopenRate
            self.unsubRate = unsubRate
        }
    }
}

extension Mailchimp.CampaignReport {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListStats: Hashable, Sendable, JSON.Coded {
        public var clickRate: Double?
        public var openRate: Double?
        public var proxyExcludedOpenRate: Double?
        public var subRate: Double?
        public var unsubRate: Double?

        public init(clickRate: Double? = nil, openRate: Double? = nil, proxyExcludedOpenRate: Double? = nil, subRate: Double? = nil, unsubRate: Double? = nil) {
            self.clickRate = clickRate
            self.openRate = openRate
            self.proxyExcludedOpenRate = proxyExcludedOpenRate
            self.subRate = subRate
            self.unsubRate = unsubRate
        }
    }
}

extension Mailchimp.CampaignReport {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Opens: Hashable, Sendable, JSON.Coded {
        public var lastOpen: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var openRate: Double?
        public var opensTotal: Int64?
        public var proxyExcludedOpenRate: Double?
        public var proxyExcludedOpens: Int64?
        public var proxyExcludedUniqueOpens: Int64?
        public var uniqueOpens: Int64?

        public init(
            lastOpen: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            openRate: Double? = nil,
            opensTotal: Int64? = nil,
            proxyExcludedOpenRate: Double? = nil,
            proxyExcludedOpens: Int64? = nil,
            proxyExcludedUniqueOpens: Int64? = nil,
            uniqueOpens: Int64? = nil
        ) {
            self.lastOpen = lastOpen
            self.openRate = openRate
            self.opensTotal = opensTotal
            self.proxyExcludedOpenRate = proxyExcludedOpenRate
            self.proxyExcludedOpens = proxyExcludedOpens
            self.proxyExcludedUniqueOpens = proxyExcludedUniqueOpens
            self.uniqueOpens = uniqueOpens
        }
    }
}

extension Mailchimp.CampaignReport {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShareReport: Hashable, Sendable, JSON.Coded {
        public var sharePassword: String?
        public var shareUrl: String?

        public init(sharePassword: String? = nil, shareUrl: String? = nil) {
            self.sharePassword = sharePassword
            self.shareUrl = shareUrl
        }
    }
}

extension Mailchimp.CampaignReport {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Timeseries: Hashable, Sendable, JSON.Coded {
        public var emailsSent: Int64?
        public var proxyExcludedUniqueOpens: Int64?
        public var recipientsClicks: Int64?
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var uniqueOpens: Int64?

        public init(
            emailsSent: Int64? = nil,
            proxyExcludedUniqueOpens: Int64? = nil,
            recipientsClicks: Int64? = nil,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            uniqueOpens: Int64? = nil
        ) {
            self.emailsSent = emailsSent
            self.proxyExcludedUniqueOpens = proxyExcludedUniqueOpens
            self.recipientsClicks = recipientsClicks
            self.timestamp = timestamp
            self.uniqueOpens = uniqueOpens
        }
    }
}

extension Mailchimp.CampaignReport {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Timewarp: Hashable, Sendable, JSON.Coded {
        public var bounces: Int64?
        public var clicks: Int64?
        public var gmtOffset: Int64?
        public var lastClick: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastOpen: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var opens: Int64?
        public var uniqueClicks: Int64?
        public var uniqueOpens: Int64?

        public init(
            bounces: Int64? = nil,
            clicks: Int64? = nil,
            gmtOffset: Int64? = nil,
            lastClick: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastOpen: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            opens: Int64? = nil,
            uniqueClicks: Int64? = nil,
            uniqueOpens: Int64? = nil
        ) {
            self.bounces = bounces
            self.clicks = clicks
            self.gmtOffset = gmtOffset
            self.lastClick = lastClick
            self.lastOpen = lastOpen
            self.opens = opens
            self.uniqueClicks = uniqueClicks
            self.uniqueOpens = uniqueOpens
        }
    }
}
