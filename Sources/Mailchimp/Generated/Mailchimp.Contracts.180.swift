public import Form
public import Mailchimp_Contracts_4
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.Report {
    public struct DomainPerformance: Sendable {
        package let contract: MailchimpContracts.API
        package let campaignId: String
    }
}

extension Mailchimp.Path.Report {
    public var domainPerformance: Mailchimp.Path.Report.DomainPerformance { .init(contract: contract, campaignId: campaignId) }
}

extension Mailchimp.Path.Report.DomainPerformance {
    public func list(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts4.Reports.DomainPerformance.Reply.List {
        try await self.contract.reports.domainPerformance.list(
            campaignId: self.campaignId,
            MailchimpContracts4.Reports.DomainPerformance.Request.ListQuery(fields: fields, excludeFields: excludeFields)
        )
    }
}
