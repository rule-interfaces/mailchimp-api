public import Form
public import Mailchimp
public import Mailchimp_API_Contracts_4
public import Mailchimp_API_Types

extension Mailchimp.Path.Report {
    public struct Advice: Sendable {
        package let contract: MailchimpContracts.API
        package let campaignId: String
    }
}

extension Mailchimp.Path.Report {
    public var advice: Mailchimp.Path.Report.Advice { .init(contract: contract, campaignId: campaignId) }
}

extension Mailchimp.Path.Report.Advice {
    public func list(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) async throws(Mailchimp.Failure) -> MailchimpContracts4.Reports.Advice.Reply.List {
        try await self.contract.reports.advice.list(campaignId: self.campaignId, MailchimpContracts4.Reports.Advice.Request.ListQuery(fields: fields, excludeFields: excludeFields))
    }
}
