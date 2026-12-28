import Mailchimp_Contracts_1
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.Campaign.Actions {
    public struct Unschedule: Sendable {
        package let contract: MailchimpContracts.API
        package let campaignId: String
    }
}

extension Mailchimp.Path.Campaign.Actions {
    public var unschedule: Mailchimp.Path.Campaign.Actions.Unschedule { .init(contract: contract, campaignId: campaignId) }
}

extension Mailchimp.Path.Campaign.Actions.Unschedule {
    public func create() async throws(Mailchimp.Failure) { try await self.contract.campaigns.actions.unschedule.create(campaignId: self.campaignId) }
}
