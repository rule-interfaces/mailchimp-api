import Mailchimp_Contracts_4
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.SmsCampaign.Actions {
    public struct CancelSend: Sendable {
        package let contract: MailchimpContracts.API
        package let smsCampaignId: String
    }
}

extension Mailchimp.Path.SmsCampaign.Actions {
    public var cancelSend: Mailchimp.Path.SmsCampaign.Actions.CancelSend { .init(contract: contract, smsCampaignId: smsCampaignId) }
}

extension Mailchimp.Path.SmsCampaign.Actions.CancelSend {
    public func create() async throws(Mailchimp.Failure) { try await self.contract.smsCampaigns.actions.cancelSend.create(smsCampaignId: self.smsCampaignId) }
}
