public import Form
public import Mailchimp_Contracts_4
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.Report {
    public struct OpenDetails: Sendable {
        package let contract: MailchimpContracts.API
        package let campaignId: String
    }
}

extension Mailchimp.Path.Report {
    public var openDetails: Mailchimp.Path.Report.OpenDetails { .init(contract: contract, campaignId: campaignId) }
}

extension Mailchimp.Path.Report.OpenDetails {
    public func list(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        count: Int64? = nil,
        offset: Int64? = nil,
        since: String? = nil,
        sortField: String? = nil,
        sortDir: MailchimpContracts4.Reports.OpenDetails.Request.ListQuery.SortDir? = nil,
        filterBots: Bool? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts4.Reports.OpenDetails.Reply.List {
        try await self.contract.reports.openDetails.list(
            campaignId: self.campaignId,
            MailchimpContracts4.Reports.OpenDetails.Request.ListQuery(
                fields: fields,
                excludeFields: excludeFields,
                count: count,
                offset: offset,
                since: since,
                sortField: sortField,
                sortDir: sortDir,
                filterBots: filterBots
            )
        )
    }
}
