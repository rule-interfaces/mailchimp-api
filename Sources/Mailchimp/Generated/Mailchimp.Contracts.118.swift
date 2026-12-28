public import Form
public import Mailchimp_Contracts_1
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_1

extension Mailchimp.Path.Campaign {
    public struct Content: Sendable {
        package let contract: MailchimpContracts.API
        package let campaignId: String
    }
}

extension Mailchimp.Path.Campaign {
    public var content: Mailchimp.Path.Campaign.Content { .init(contract: contract, campaignId: campaignId) }
}

extension Mailchimp.Path.Campaign.Content {
    public func get(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) async throws(Mailchimp.Failure) -> Mailchimp.CampaignContent {
        try await self.contract.campaigns.content.get(campaignId: self.campaignId, MailchimpContracts1.Campaigns.Content.Request.GetQuery(fields: fields, excludeFields: excludeFields))
    }

    public func replace(
        links: [MailchimpContracts1.Campaigns.Content.Request.Replace.Links]? = nil,
        archiveHtml: String? = nil,
        html: String? = nil,
        plainText: String? = nil,
        variateContents: [MailchimpContracts1.Campaigns.Content.Request.Replace.VariateContents]? = nil
    ) async throws(Mailchimp.Failure) -> Mailchimp.CampaignContent {
        try await self.contract.campaigns.content.replace(
            campaignId: self.campaignId,
            MailchimpContracts1.Campaigns.Content.Request.Replace(links: links, archiveHtml: archiveHtml, html: html, plainText: plainText, variateContents: variateContents)
        )
    }
}
