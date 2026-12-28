public import Form
public import Mailchimp_Contracts_4
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.Report.Link {
    public struct Members: Sendable {
        package let contract: MailchimpContracts.API
        package let campaignId: String
        package let linkId: String
    }
}

extension Mailchimp.Path.Report.Link {
    public var members: Mailchimp.Path.Report.Link.Members { .init(contract: contract, campaignId: campaignId, linkId: linkId) }
}

extension Mailchimp.Path.Report.Link.Members {
    public func list(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        count: Int64? = nil,
        offset: Int64? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts4.Reports.ClickDetails.Members.Reply.List {
        try await self.contract.reports.clickDetails.members.list(
            campaignId: self.campaignId,
            linkId: self.linkId,
            MailchimpContracts4.Reports.ClickDetails.Members.Request.ListQuery(fields: fields, excludeFields: excludeFields, count: count, offset: offset)
        )
    }
}
