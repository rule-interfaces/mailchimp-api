public import Form
public import Mailchimp_Contracts_4
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.SmsCampaign {
    public struct Content: Sendable {
        package let contract: MailchimpContracts.API
        package let smsCampaignId: String
    }
}

extension Mailchimp.Path.SmsCampaign {
    public var content: Mailchimp.Path.SmsCampaign.Content { .init(contract: contract, smsCampaignId: smsCampaignId) }
}

extension Mailchimp.Path.SmsCampaign.Content {
    public func get(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) async throws(Mailchimp.Failure) -> Mailchimp.SmsCampaignContent {
        try await self.contract.smsCampaigns.content.get(smsCampaignId: self.smsCampaignId, MailchimpContracts4.SmsCampaigns.Content.Request.GetQuery(fields: fields, excludeFields: excludeFields))
    }

    public func replace(messageBody: String, media: [MailchimpContracts4.SmsCampaigns.Content.Request.Replace.Media]? = nil) async throws(Mailchimp.Failure) -> Mailchimp.SmsCampaignContent {
        try await self.contract.smsCampaigns.content.replace(smsCampaignId: self.smsCampaignId, MailchimpContracts4.SmsCampaigns.Content.Request.Replace(messageBody: messageBody, media: media))
    }
}
