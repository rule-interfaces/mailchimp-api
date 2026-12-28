public import JSON
public import JSON_Macros
public import Mailchimp_Publications

extension Mailchimp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CampaignTrackingOptions: Hashable, Sendable, JSON.Coded {
        public var capsule: Mailchimp.CampaignTrackingOptions.Capsule?
        public var clicktale: String?
        public var ecomm360: Bool?
        public var goalTracking: Bool?
        public var googleAnalytics: String?
        public var htmlClicks: Bool?
        public var opens: Bool?
        public var salesforce: Mailchimp.CampaignTrackingOptions.Salesforce?
        public var textClicks: Bool?

        public init(
            capsule: Mailchimp.CampaignTrackingOptions.Capsule? = nil,
            clicktale: String? = nil,
            ecomm360: Bool? = nil,
            goalTracking: Bool? = nil,
            googleAnalytics: String? = nil,
            htmlClicks: Bool? = nil,
            opens: Bool? = nil,
            salesforce: Mailchimp.CampaignTrackingOptions.Salesforce? = nil,
            textClicks: Bool? = nil
        ) {
            self.capsule = capsule
            self.clicktale = clicktale
            self.ecomm360 = ecomm360
            self.goalTracking = goalTracking
            self.googleAnalytics = googleAnalytics
            self.htmlClicks = htmlClicks
            self.opens = opens
            self.salesforce = salesforce
            self.textClicks = textClicks
        }
    }
}

extension Mailchimp.CampaignTrackingOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Capsule: Hashable, Sendable, JSON.Coded {
        public var notes: Bool?

        public init(notes: Bool? = nil) {
            self.notes = notes
        }
    }
}

extension Mailchimp.CampaignTrackingOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Salesforce: Hashable, Sendable, JSON.Coded {
        public var campaign: Bool?
        public var notes: Bool?

        public init(campaign: Bool? = nil, notes: Bool? = nil) {
            self.campaign = campaign
            self.notes = notes
        }
    }
}
