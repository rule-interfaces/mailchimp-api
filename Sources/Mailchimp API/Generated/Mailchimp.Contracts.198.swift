public import Mailchimp

extension Mailchimp.Path.SmsCampaign {
    public struct Actions: Sendable {
        package let contract: MailchimpContracts.API
        package let smsCampaignId: String
    }
}

extension Mailchimp.Path.SmsCampaign {
    public var actions: Mailchimp.Path.SmsCampaign.Actions { .init(contract: contract, smsCampaignId: smsCampaignId) }
}
