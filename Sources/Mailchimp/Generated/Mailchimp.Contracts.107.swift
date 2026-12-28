public import Form
public import Mailchimp_Contracts_1
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_1

extension Mailchimp.Path {
    public struct Campaign: Sendable {
        package let contract: MailchimpContracts.API
        package let campaignId: String
    }
}

extension Mailchimp.Path {
    public func campaign(_ campaignId: String) -> Mailchimp.Path.Campaign { .init(contract: contract, campaignId: campaignId) }
}

extension Mailchimp.Path.Campaign {
    public func get(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        includeResendShortcutEligibility: Bool? = nil,
        includeResendShortcutUsage: Bool? = nil
    ) async throws(Mailchimp.Failure) -> Mailchimp.Campaign {
        try await self.contract.campaigns.get(
            campaignId: self.campaignId,
            MailchimpContracts1.Campaigns.Request.GetQuery(
                fields: fields,
                excludeFields: excludeFields,
                includeResendShortcutEligibility: includeResendShortcutEligibility,
                includeResendShortcutUsage: includeResendShortcutUsage
            )
        )
    }

    public func update(
        recipients: MailchimpContracts1.Campaigns.Request.Update.Recipients? = nil,
        rssOpts: MailchimpContracts1.Campaigns.Request.Update.RssOpts? = nil,
        settings: MailchimpContracts1.Campaigns.Request.Update.Settings? = nil,
        socialCard: MailchimpContracts1.Campaigns.Request.Update.SocialCard? = nil,
        tracking: Mailchimp.CampaignTrackingOptions? = nil,
        variateSettings: MailchimpContracts1.Campaigns.Request.Update.VariateSettings? = nil
    ) async throws(Mailchimp.Failure) -> Mailchimp.Campaign {
        try await self.contract.campaigns.update(
            campaignId: self.campaignId,
            MailchimpContracts1.Campaigns.Request.Update(recipients: recipients, rssOpts: rssOpts, settings: settings, socialCard: socialCard, tracking: tracking, variateSettings: variateSettings)
        )
    }

    public func delete() async throws(Mailchimp.Failure) { try await self.contract.campaigns.delete(campaignId: self.campaignId) }
}
