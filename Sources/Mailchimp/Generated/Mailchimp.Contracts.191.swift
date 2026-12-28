public import Form
public import Mailchimp_Contracts_4
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.Report {
    public struct Unsubscribed: Sendable {
        package let contract: MailchimpContracts.API
        package let campaignId: String
    }
}

extension Mailchimp.Path.Report {
    public var unsubscribed: Mailchimp.Path.Report.Unsubscribed { .init(contract: contract, campaignId: campaignId) }
}

extension Mailchimp.Path.Report.Unsubscribed {
    public func list(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        count: Int64? = nil,
        offset: Int64? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts4.Reports.Unsubscribed.Reply.List {
        try await self.contract.reports.unsubscribed.list(
            campaignId: self.campaignId,
            MailchimpContracts4.Reports.Unsubscribed.Request.ListQuery(fields: fields, excludeFields: excludeFields, count: count, offset: offset)
        )
    }
}
