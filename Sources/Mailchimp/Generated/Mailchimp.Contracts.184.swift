public import Form
import Mailchimp_Contracts_4
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_1

extension Mailchimp.Path.Report.EmailActivity {
    public struct Item: Sendable {
        package let contract: MailchimpContracts.API
        package let campaignId: String
        package let subscriberHash: String
    }
}

extension Mailchimp.Path.Report.EmailActivity {
    public func callAsFunction(_ subscriberHash: String) -> Mailchimp.Path.Report.EmailActivity.Item { .init(contract: contract, campaignId: campaignId, subscriberHash: subscriberHash) }
}

extension Mailchimp.Path.Report.EmailActivity.Item {
    public func get(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        since: String? = nil,
        filterBots: Bool? = nil
    ) async throws(Mailchimp.Failure) -> Mailchimp.EmailActivity {
        try await self.contract.reports.emailActivity.get(
            campaignId: self.campaignId,
            subscriberHash: self.subscriberHash,
            MailchimpContracts4.Reports.EmailActivity.Request.GetQuery(fields: fields, excludeFields: excludeFields, since: since, filterBots: filterBots)
        )
    }
}
