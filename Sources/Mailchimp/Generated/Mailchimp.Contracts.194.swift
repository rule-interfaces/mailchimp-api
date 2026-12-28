public import Form
import Mailchimp_Contracts_4
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_1

extension Mailchimp.Path.Report {
    public struct Link: Sendable {
        package let contract: MailchimpContracts.API
        package let campaignId: String
        package let linkId: String
    }
}

extension Mailchimp.Path.Report {
    public func link(_ linkId: String) -> Mailchimp.Path.Report.Link { .init(contract: contract, campaignId: campaignId, linkId: linkId) }
}

extension Mailchimp.Path.Report.Link {
    public func get(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil, filterBots: Bool? = nil) async throws(Mailchimp.Failure) -> Mailchimp.ClickDetailReport {
        try await self.contract.reports.clickDetails.get(
            campaignId: self.campaignId,
            linkId: self.linkId,
            MailchimpContracts4.Reports.ClickDetails.Request.GetQuery(fields: fields, excludeFields: excludeFields, filterBots: filterBots)
        )
    }
}
