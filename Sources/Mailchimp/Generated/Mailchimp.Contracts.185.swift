public import Form
public import Mailchimp_Contracts_4
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.Report {
    public struct Locations: Sendable {
        package let contract: MailchimpContracts.API
        package let campaignId: String
    }
}

extension Mailchimp.Path.Report {
    public var locations: Mailchimp.Path.Report.Locations { .init(contract: contract, campaignId: campaignId) }
}

extension Mailchimp.Path.Report.Locations {
    public func list(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        count: Int64? = nil,
        offset: Int64? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts4.Reports.Locations.Reply.List {
        try await self.contract.reports.locations.list(
            campaignId: self.campaignId,
            MailchimpContracts4.Reports.Locations.Request.ListQuery(fields: fields, excludeFields: excludeFields, count: count, offset: offset)
        )
    }
}
