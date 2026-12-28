public import Form
public import Mailchimp_Contracts_4
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.Report {
    public struct SentTo: Sendable {
        package let contract: MailchimpContracts.API
        package let campaignId: String
    }
}

extension Mailchimp.Path.Report {
    public var sentTo: Mailchimp.Path.Report.SentTo { .init(contract: contract, campaignId: campaignId) }
}

extension Mailchimp.Path.Report.SentTo {
    public func list(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        count: Int64? = nil,
        offset: Int64? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts4.Reports.SentTo.Reply.List {
        try await self.contract.reports.sentTo.list(
            campaignId: self.campaignId,
            MailchimpContracts4.Reports.SentTo.Request.ListQuery(fields: fields, excludeFields: excludeFields, count: count, offset: offset)
        )
    }
}
