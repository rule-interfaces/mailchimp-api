public import Form
public import Mailchimp_Contracts_4
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.Report {
    public struct AbuseReports: Sendable {
        package let contract: MailchimpContracts.API
        package let campaignId: String
    }
}

extension Mailchimp.Path.Report {
    public var abuseReports: Mailchimp.Path.Report.AbuseReports { .init(contract: contract, campaignId: campaignId) }
}

extension Mailchimp.Path.Report.AbuseReports {
    public func list(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) async throws(Mailchimp.Failure) -> MailchimpContracts4.Reports.AbuseReports.Reply.List {
        try await self.contract.reports.abuseReports.list(campaignId: self.campaignId, MailchimpContracts4.Reports.AbuseReports.Request.ListQuery(fields: fields, excludeFields: excludeFields))
    }
}
