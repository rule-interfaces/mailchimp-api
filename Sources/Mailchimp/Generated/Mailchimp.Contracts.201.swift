import Mailchimp_Contracts_4
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.SmsCampaign.Actions {
    public struct Send: Sendable {
        package let contract: MailchimpContracts.API
        package let smsCampaignId: String
    }
}

extension Mailchimp.Path.SmsCampaign.Actions {
    public var send: Mailchimp.Path.SmsCampaign.Actions.Send { .init(contract: contract, smsCampaignId: smsCampaignId) }
}

extension Mailchimp.Path.SmsCampaign.Actions.Send {
    public func create() async throws(Mailchimp.Failure) { try await self.contract.smsCampaigns.actions.send.create(smsCampaignId: self.smsCampaignId) }
}
