public import Form
public import Mailchimp_Contracts_4
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.Report {
    public struct EcommerceProductActivity: Sendable {
        package let contract: MailchimpContracts.API
        package let campaignId: String
    }
}

extension Mailchimp.Path.Report {
    public var ecommerceProductActivity: Mailchimp.Path.Report.EcommerceProductActivity { .init(contract: contract, campaignId: campaignId) }
}

extension Mailchimp.Path.Report.EcommerceProductActivity {
    public func list(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        count: Int64? = nil,
        offset: Int64? = nil,
        sortField: MailchimpContracts4.Reports.EcommerceProductActivity.Request.ListQuery.SortField? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts4.Reports.EcommerceProductActivity.Reply.List {
        try await self.contract.reports.ecommerceProductActivity.list(
            campaignId: self.campaignId,
            MailchimpContracts4.Reports.EcommerceProductActivity.Request.ListQuery(fields: fields, excludeFields: excludeFields, count: count, offset: offset, sortField: sortField)
        )
    }
}
