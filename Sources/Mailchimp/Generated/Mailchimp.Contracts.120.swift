public import Form
public import Mailchimp_Contracts_1
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.Campaign {
    public struct SendChecklist: Sendable {
        package let contract: MailchimpContracts.API
        package let campaignId: String
    }
}

extension Mailchimp.Path.Campaign {
    public var sendChecklist: Mailchimp.Path.Campaign.SendChecklist { .init(contract: contract, campaignId: campaignId) }
}

extension Mailchimp.Path.Campaign.SendChecklist {
    public func get(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) async throws(Mailchimp.Failure) -> MailchimpContracts1.Campaigns.SendChecklist.Reply.Get {
        try await self.contract.campaigns.sendChecklist.get(campaignId: self.campaignId, MailchimpContracts1.Campaigns.SendChecklist.Request.GetQuery(fields: fields, excludeFields: excludeFields))
    }
}
