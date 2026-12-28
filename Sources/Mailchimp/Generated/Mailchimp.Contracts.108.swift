public import Mailchimp_Publications

extension Mailchimp.Path.Campaign {
    public struct Actions: Sendable {
        package let contract: MailchimpContracts.API
        package let campaignId: String
    }
}

extension Mailchimp.Path.Campaign {
    public var actions: Mailchimp.Path.Campaign.Actions { .init(contract: contract, campaignId: campaignId) }
}
