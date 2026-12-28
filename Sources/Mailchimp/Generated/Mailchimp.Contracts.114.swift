public import Coder
public import IETF_RFC_3339
public import Mailchimp_Contracts_1
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.Campaign.Actions {
    public struct Schedule: Sendable {
        package let contract: MailchimpContracts.API
        package let campaignId: String
    }
}

extension Mailchimp.Path.Campaign.Actions {
    public var schedule: Mailchimp.Path.Campaign.Actions.Schedule { .init(contract: contract, campaignId: campaignId) }
}

extension Mailchimp.Path.Campaign.Actions.Schedule {
    public func create(
        scheduleTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        batchDelivery: MailchimpContracts1.Campaigns.Actions.Schedule.Request.Create.BatchDelivery? = nil,
        timewarp: Bool? = nil
    ) async throws(Mailchimp.Failure) {
        try await self.contract.campaigns.actions.schedule.create(
            campaignId: self.campaignId,
            MailchimpContracts1.Campaigns.Actions.Schedule.Request.Create(scheduleTime: scheduleTime, batchDelivery: batchDelivery, timewarp: timewarp)
        )
    }
}
