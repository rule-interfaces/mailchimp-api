import Mailchimp_Contracts_1
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.Campaign.Actions {
    public struct Send: Sendable {
        package let contract: MailchimpContracts.API
        package let campaignId: String
    }
}

extension Mailchimp.Path.Campaign.Actions {
    public var send: Mailchimp.Path.Campaign.Actions.Send { .init(contract: contract, campaignId: campaignId) }
}

extension Mailchimp.Path.Campaign.Actions.Send {
    public func create() async throws(Mailchimp.Failure) { try await self.contract.campaigns.actions.send.create(campaignId: self.campaignId) }
}
