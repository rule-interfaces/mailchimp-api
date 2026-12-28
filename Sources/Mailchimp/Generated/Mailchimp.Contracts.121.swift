public import Form
import Mailchimp_Contracts_1
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_1

extension Mailchimp.Path.Campaign {
    public struct FeedbackStep: Sendable {
        package let contract: MailchimpContracts.API
        package let campaignId: String
        package let feedbackId: String
    }
}

extension Mailchimp.Path.Campaign {
    public func feedback(_ feedbackId: String) -> Mailchimp.Path.Campaign.FeedbackStep { .init(contract: contract, campaignId: campaignId, feedbackId: feedbackId) }
}

extension Mailchimp.Path.Campaign.FeedbackStep {
    public func get(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) async throws(Mailchimp.Failure) -> Mailchimp.CampaignFeedback {
        try await self.contract.campaigns.feedback.get(
            campaignId: self.campaignId,
            feedbackId: self.feedbackId,
            MailchimpContracts1.Campaigns.Feedback.Request.GetQuery(fields: fields, excludeFields: excludeFields)
        )
    }

    public func update(blockId: Int64? = nil, isComplete: Bool? = nil, message: String? = nil) async throws(Mailchimp.Failure) -> Mailchimp.CampaignFeedback {
        try await self.contract.campaigns.feedback.update(
            campaignId: self.campaignId,
            feedbackId: self.feedbackId,
            MailchimpContracts1.Campaigns.Feedback.Request.Update(blockId: blockId, isComplete: isComplete, message: message)
        )
    }

    public func delete() async throws(Mailchimp.Failure) { try await self.contract.campaigns.feedback.delete(campaignId: self.campaignId, feedbackId: self.feedbackId) }
}
