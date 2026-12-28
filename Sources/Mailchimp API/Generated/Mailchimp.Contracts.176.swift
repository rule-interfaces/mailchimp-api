public import Form
public import Mailchimp
import Mailchimp_API_Contracts_4
public import Mailchimp_API_Types
public import Mailchimp_API_Types_1

extension Mailchimp.Path {
    public struct Report: Sendable {
        package let contract: MailchimpContracts.API
        package let campaignId: String
    }
}

extension Mailchimp.Path {
    public func report(_ campaignId: String) -> Mailchimp.Path.Report { .init(contract: contract, campaignId: campaignId) }
}

extension Mailchimp.Path.Report {
    public func get(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) async throws(Mailchimp.Failure) -> Mailchimp.CampaignReport {
        try await self.contract.reports.get(campaignId: self.campaignId, MailchimpContracts4.Reports.Request.GetQuery(fields: fields, excludeFields: excludeFields))
    }
}
