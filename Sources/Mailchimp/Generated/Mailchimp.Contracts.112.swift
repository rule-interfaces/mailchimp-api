import Mailchimp_Contracts_1
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.Campaign.Actions {
    public struct Replicate: Sendable {
        package let contract: MailchimpContracts.API
        package let campaignId: String
    }
}

extension Mailchimp.Path.Campaign.Actions {
    public var replicate: Mailchimp.Path.Campaign.Actions.Replicate { .init(contract: contract, campaignId: campaignId) }
}

extension Mailchimp.Path.Campaign.Actions.Replicate {
    public func create() async throws(Mailchimp.Failure) -> Mailchimp.Campaign { try await self.contract.campaigns.actions.replicate.create(campaignId: self.campaignId) }
}
