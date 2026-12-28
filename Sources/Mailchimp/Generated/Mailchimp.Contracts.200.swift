public import Coder
public import IETF_RFC_3339
import Mailchimp_Contracts_4
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.SmsCampaign.Actions {
    public struct Schedule: Sendable {
        package let contract: MailchimpContracts.API
        package let smsCampaignId: String
    }
}

extension Mailchimp.Path.SmsCampaign.Actions {
    public var schedule: Mailchimp.Path.SmsCampaign.Actions.Schedule { .init(contract: contract, smsCampaignId: smsCampaignId) }
}

extension Mailchimp.Path.SmsCampaign.Actions.Schedule {
    public func create(scheduleTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) async throws(Mailchimp.Failure) {
        try await self.contract.smsCampaigns.actions.schedule.create(smsCampaignId: self.smsCampaignId, MailchimpContracts4.SmsCampaigns.Actions.Schedule.Request.Create(scheduleTime: scheduleTime))
    }
}
