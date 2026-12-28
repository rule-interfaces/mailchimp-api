public import Form
import Mailchimp_Contracts_4
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_2

extension Mailchimp.Path.Report.OpenDetails {
    public struct Item: Sendable {
        package let contract: MailchimpContracts.API
        package let campaignId: String
        package let subscriberHash: String
    }
}

extension Mailchimp.Path.Report.OpenDetails {
    public func callAsFunction(_ subscriberHash: String) -> Mailchimp.Path.Report.OpenDetails.Item { .init(contract: contract, campaignId: campaignId, subscriberHash: subscriberHash) }
}

extension Mailchimp.Path.Report.OpenDetails.Item {
    public func get(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil, filterBots: Bool? = nil) async throws(Mailchimp.Failure) -> Mailchimp.OpenActivity {
        try await self.contract.reports.openDetails.get(
            campaignId: self.campaignId,
            subscriberHash: self.subscriberHash,
            MailchimpContracts4.Reports.OpenDetails.Request.GetQuery(fields: fields, excludeFields: excludeFields, filterBots: filterBots)
        )
    }
}
