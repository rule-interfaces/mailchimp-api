public import Form
import Mailchimp_Contracts_4
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_1

extension Mailchimp.Path.Report {
    public struct AbuseReport: Sendable {
        package let contract: MailchimpContracts.API
        package let campaignId: String
        package let reportId: String
    }
}

extension Mailchimp.Path.Report {
    public func abuseReport(_ reportId: String) -> Mailchimp.Path.Report.AbuseReport { .init(contract: contract, campaignId: campaignId, reportId: reportId) }
}

extension Mailchimp.Path.Report.AbuseReport {
    public func get(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) async throws(Mailchimp.Failure) -> Mailchimp.AbuseComplaint {
        try await self.contract.reports.abuseReports.get(
            campaignId: self.campaignId,
            reportId: self.reportId,
            MailchimpContracts4.Reports.AbuseReports.Request.GetQuery(fields: fields, excludeFields: excludeFields)
        )
    }
}
