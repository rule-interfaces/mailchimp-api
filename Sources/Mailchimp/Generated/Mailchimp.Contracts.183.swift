public import Form
public import Mailchimp_Contracts_4
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.Report {
    public struct EmailActivity: Sendable {
        package let contract: MailchimpContracts.API
        package let campaignId: String
    }
}

extension Mailchimp.Path.Report {
    public var emailActivity: Mailchimp.Path.Report.EmailActivity { .init(contract: contract, campaignId: campaignId) }
}

extension Mailchimp.Path.Report.EmailActivity {
    public func list(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        count: Int64? = nil,
        offset: Int64? = nil,
        since: String? = nil,
        filterBots: Bool? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts4.Reports.EmailActivity.Reply.List {
        try await self.contract.reports.emailActivity.list(
            campaignId: self.campaignId,
            MailchimpContracts4.Reports.EmailActivity.Request.ListQuery(fields: fields, excludeFields: excludeFields, count: count, offset: offset, since: since, filterBots: filterBots)
        )
    }
}
