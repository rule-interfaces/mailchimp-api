public import Mailchimp_Contracts_1
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.Campaign.Actions {
    public struct CreateResend: Sendable {
        package let contract: MailchimpContracts.API
        package let campaignId: String
    }
}

extension Mailchimp.Path.Campaign.Actions {
    public var createResend: Mailchimp.Path.Campaign.Actions.CreateResend { .init(contract: contract, campaignId: campaignId) }
}

extension Mailchimp.Path.Campaign.Actions.CreateResend {
    public func create(shortcutType: MailchimpContracts1.Campaigns.Actions.CreateResend.Request.Create.ShortcutType? = nil) async throws(Mailchimp.Failure) -> Mailchimp.Campaign {
        try await self.contract.campaigns.actions.createResend.create(campaignId: self.campaignId, MailchimpContracts1.Campaigns.Actions.CreateResend.Request.Create(shortcutType: shortcutType))
    }
}
