public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Mailchimp_Publications

extension Mailchimp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClickDetailReport: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [Mailchimp.ClickDetailReport.Links]?
        public var abSplit: Mailchimp.ClickDetailReport.AbSplit?
        public var campaignId: String?
        public var clickPercentage: Double?
        public var id: String?
        public var lastClick: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var totalClicks: Int64?
        public var uniqueClickPercentage: Double?
        public var uniqueClicks: Int64?
        public var url: String?

        public init(
            links: [Mailchimp.ClickDetailReport.Links]? = nil,
            abSplit: Mailchimp.ClickDetailReport.AbSplit? = nil,
            campaignId: String? = nil,
            clickPercentage: Double? = nil,
            id: String? = nil,
            lastClick: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            totalClicks: Int64? = nil,
            uniqueClickPercentage: Double? = nil,
            uniqueClicks: Int64? = nil,
            url: String? = nil
        ) {
            self.links = links
            self.abSplit = abSplit
            self.campaignId = campaignId
            self.clickPercentage = clickPercentage
            self.id = id
            self.lastClick = lastClick
            self.totalClicks = totalClicks
            self.uniqueClickPercentage = uniqueClickPercentage
            self.uniqueClicks = uniqueClicks
            self.url = url
        }
    }
}

extension Mailchimp.ClickDetailReport.Links.Method {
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

extension Mailchimp.ClickDetailReport.Links {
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

extension Mailchimp.ClickDetailReport.AbSplit {
    @Coded(keys: .snake, nulls: .omitted)
    public struct A: Hashable, Sendable, JSON.Coded {
        public var clickPercentageA: Double?
        public var totalClicksA: Int64?
        public var uniqueClickPercentageA: Double?
        public var uniqueClicksA: Int64?

        public init(clickPercentageA: Double? = nil, totalClicksA: Int64? = nil, uniqueClickPercentageA: Double? = nil, uniqueClicksA: Int64? = nil) {
            self.clickPercentageA = clickPercentageA
            self.totalClicksA = totalClicksA
            self.uniqueClickPercentageA = uniqueClickPercentageA
            self.uniqueClicksA = uniqueClicksA
        }
    }
}

extension Mailchimp.ClickDetailReport.AbSplit {
    @Coded(keys: .snake, nulls: .omitted)
    public struct B: Hashable, Sendable, JSON.Coded {
        public var clickPercentageB: Double?
        public var totalClicksB: Int64?
        public var uniqueClickPercentageB: Double?
        public var uniqueClicksB: Int64?

        public init(clickPercentageB: Double? = nil, totalClicksB: Int64? = nil, uniqueClickPercentageB: Double? = nil, uniqueClicksB: Int64? = nil) {
            self.clickPercentageB = clickPercentageB
            self.totalClicksB = totalClicksB
            self.uniqueClickPercentageB = uniqueClickPercentageB
            self.uniqueClicksB = uniqueClicksB
        }
    }
}

extension Mailchimp.ClickDetailReport {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: Mailchimp.ClickDetailReport.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: Mailchimp.ClickDetailReport.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension Mailchimp.ClickDetailReport {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AbSplit: Hashable, Sendable, JSON.Coded {
        public var a: Mailchimp.ClickDetailReport.AbSplit.A?
        public var b: Mailchimp.ClickDetailReport.AbSplit.B?

        public init(a: Mailchimp.ClickDetailReport.AbSplit.A? = nil, b: Mailchimp.ClickDetailReport.AbSplit.B? = nil) {
            self.a = a
            self.b = b
        }
    }
}
