import Mailchimp_Contracts_1
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.Campaign.Actions {
    public struct Pause: Sendable {
        package let contract: MailchimpContracts.API
        package let campaignId: String
    }
}

extension Mailchimp.Path.Campaign.Actions {
    public var pause: Mailchimp.Path.Campaign.Actions.Pause { .init(contract: contract, campaignId: campaignId) }
}

extension Mailchimp.Path.Campaign.Actions.Pause {
    public func create() async throws(Mailchimp.Failure) { try await self.contract.campaigns.actions.pause.create(campaignId: self.campaignId) }
}
