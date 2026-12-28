import Mailchimp_Contracts_1
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.Campaign.Actions {
    public struct Resume: Sendable {
        package let contract: MailchimpContracts.API
        package let campaignId: String
    }
}

extension Mailchimp.Path.Campaign.Actions {
    public var resume: Mailchimp.Path.Campaign.Actions.Resume { .init(contract: contract, campaignId: campaignId) }
}

extension Mailchimp.Path.Campaign.Actions.Resume {
    public func create() async throws(Mailchimp.Failure) { try await self.contract.campaigns.actions.resume.create(campaignId: self.campaignId) }
}
