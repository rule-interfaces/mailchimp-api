public import Form
import Mailchimp_Contracts_4
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.Report.Unsubscribed {
    public struct Item: Sendable {
        package let contract: MailchimpContracts.API
        package let campaignId: String
        package let subscriberHash: String
    }
}

extension Mailchimp.Path.Report.Unsubscribed {
    public func callAsFunction(_ subscriberHash: String) -> Mailchimp.Path.Report.Unsubscribed.Item { .init(contract: contract, campaignId: campaignId, subscriberHash: subscriberHash) }
}

extension Mailchimp.Path.Report.Unsubscribed.Item {
    public func get(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) async throws(Mailchimp.Failure) -> Mailchimp.Unsubscribes {
        try await self.contract.reports.unsubscribed.get(
            campaignId: self.campaignId,
            subscriberHash: self.subscriberHash,
            MailchimpContracts4.Reports.Unsubscribed.Request.GetQuery(fields: fields, excludeFields: excludeFields)
        )
    }
}
