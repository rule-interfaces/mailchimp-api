public import Form
public import Mailchimp_Contracts_1
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.Campaign {
    public struct Feedback: Sendable {
        package let contract: MailchimpContracts.API
        package let campaignId: String
    }
}

extension Mailchimp.Path.Campaign {
    public var feedback: Mailchimp.Path.Campaign.Feedback { .init(contract: contract, campaignId: campaignId) }
}

extension Mailchimp.Path.Campaign.Feedback {
    public func list(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) async throws(Mailchimp.Failure) -> MailchimpContracts1.Campaigns.Feedback.Reply.List {
        try await self.contract.campaigns.feedback.list(campaignId: self.campaignId, MailchimpContracts1.Campaigns.Feedback.Request.ListQuery(fields: fields, excludeFields: excludeFields))
    }

    public func create(message: String, blockId: Int64? = nil, isComplete: Bool? = nil) async throws(Mailchimp.Failure) -> MailchimpContracts1.Campaigns.Feedback.Reply.Create {
        try await self.contract.campaigns.feedback.create(
            campaignId: self.campaignId,
            MailchimpContracts1.Campaigns.Feedback.Request.Create(message: message, blockId: blockId, isComplete: isComplete)
        )
    }
}
