import Mailchimp_Contracts_1
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.Campaign.Actions {
    public struct CancelSend: Sendable {
        package let contract: MailchimpContracts.API
        package let campaignId: String
    }
}

extension Mailchimp.Path.Campaign.Actions {
    public var cancelSend: Mailchimp.Path.Campaign.Actions.CancelSend { .init(contract: contract, campaignId: campaignId) }
}

extension Mailchimp.Path.Campaign.Actions.CancelSend {
    public func create() async throws(Mailchimp.Failure) { try await self.contract.campaigns.actions.cancelSend.create(campaignId: self.campaignId) }
}
