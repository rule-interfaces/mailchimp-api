public import Mailchimp_Contracts_1
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.Campaign.Actions {
    public struct Test: Sendable {
        package let contract: MailchimpContracts.API
        package let campaignId: String
    }
}

extension Mailchimp.Path.Campaign.Actions {
    public var test: Mailchimp.Path.Campaign.Actions.Test { .init(contract: contract, campaignId: campaignId) }
}

extension Mailchimp.Path.Campaign.Actions.Test {
    public func create(sendType: MailchimpContracts1.Campaigns.Actions.Test.Request.Create.SendType, testEmails: [String]) async throws(Mailchimp.Failure) {
        try await self.contract.campaigns.actions.test.create(campaignId: self.campaignId, MailchimpContracts1.Campaigns.Actions.Test.Request.Create(sendType: sendType, testEmails: testEmails))
    }
}
