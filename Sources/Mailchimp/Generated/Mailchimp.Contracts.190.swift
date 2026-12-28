public import Form
public import Mailchimp_Contracts_4
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.Report {
    public struct SubReports: Sendable {
        package let contract: MailchimpContracts.API
        package let campaignId: String
    }
}

extension Mailchimp.Path.Report {
    public var subReports: Mailchimp.Path.Report.SubReports { .init(contract: contract, campaignId: campaignId) }
}

extension Mailchimp.Path.Report.SubReports {
    public func list(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) async throws(Mailchimp.Failure) -> MailchimpContracts4.Reports.SubReports.Reply.List {
        try await self.contract.reports.subReports.list(campaignId: self.campaignId, MailchimpContracts4.Reports.SubReports.Request.ListQuery(fields: fields, excludeFields: excludeFields))
    }
}
