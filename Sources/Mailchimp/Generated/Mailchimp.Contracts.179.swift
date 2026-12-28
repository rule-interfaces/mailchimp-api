public import Form
public import Mailchimp_Contracts_4
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.Report {
    public struct ClickDetails: Sendable {
        package let contract: MailchimpContracts.API
        package let campaignId: String
    }
}

extension Mailchimp.Path.Report {
    public var clickDetails: Mailchimp.Path.Report.ClickDetails { .init(contract: contract, campaignId: campaignId) }
}

extension Mailchimp.Path.Report.ClickDetails {
    public func list(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        count: Int64? = nil,
        offset: Int64? = nil,
        sortField: MailchimpContracts4.Reports.ClickDetails.Request.ListQuery.SortField? = nil,
        sortDir: MailchimpContracts4.Reports.ClickDetails.Request.ListQuery.SortDir? = nil,
        filterBots: Bool? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts4.Reports.ClickDetails.Reply.List {
        try await self.contract.reports.clickDetails.list(
            campaignId: self.campaignId,
            MailchimpContracts4.Reports.ClickDetails.Request.ListQuery(
                fields: fields,
                excludeFields: excludeFields,
                count: count,
                offset: offset,
                sortField: sortField,
                sortDir: sortDir,
                filterBots: filterBots
            )
        )
    }
}
