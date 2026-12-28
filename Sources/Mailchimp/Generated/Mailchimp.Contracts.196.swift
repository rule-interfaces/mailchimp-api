public import Form
import Mailchimp_Contracts_4
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_1

extension Mailchimp.Path.Report.Link {
    public struct Member: Sendable {
        package let contract: MailchimpContracts.API
        package let campaignId: String
        package let linkId: String
        package let subscriberHash: String
    }
}

extension Mailchimp.Path.Report.Link {
    public func member(_ subscriberHash: String) -> Mailchimp.Path.Report.Link.Member { .init(contract: contract, campaignId: campaignId, linkId: linkId, subscriberHash: subscriberHash) }
}

extension Mailchimp.Path.Report.Link.Member {
    public func get(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) async throws(Mailchimp.Failure) -> Mailchimp.ClickDetailMember {
        try await self.contract.reports.clickDetails.members.get(
            campaignId: self.campaignId,
            linkId: self.linkId,
            subscriberHash: self.subscriberHash,
            MailchimpContracts4.Reports.ClickDetails.Members.Request.GetQuery(fields: fields, excludeFields: excludeFields)
        )
    }
}
