public import Form
import Mailchimp_Contracts_4
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.Report.SentTo {
    public struct Item: Sendable {
        package let contract: MailchimpContracts.API
        package let campaignId: String
        package let subscriberHash: String
    }
}

extension Mailchimp.Path.Report.SentTo {
    public func callAsFunction(_ subscriberHash: String) -> Mailchimp.Path.Report.SentTo.Item { .init(contract: contract, campaignId: campaignId, subscriberHash: subscriberHash) }
}

extension Mailchimp.Path.Report.SentTo.Item {
    public func get(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) async throws(Mailchimp.Failure) -> Mailchimp.SentTo {
        try await self.contract.reports.sentTo.get(
            campaignId: self.campaignId,
            subscriberHash: self.subscriberHash,
            MailchimpContracts4.Reports.SentTo.Request.GetQuery(fields: fields, excludeFields: excludeFields)
        )
    }
}
