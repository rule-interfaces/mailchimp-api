public import Form
import Mailchimp_Contracts_4
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path {
    public struct SmsCampaign: Sendable {
        package let contract: MailchimpContracts.API
        package let smsCampaignId: String
    }
}

extension Mailchimp.Path {
    public func smsCampaign(_ smsCampaignId: String) -> Mailchimp.Path.SmsCampaign { .init(contract: contract, smsCampaignId: smsCampaignId) }
}

extension Mailchimp.Path.SmsCampaign {
    public func get(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) async throws(Mailchimp.Failure) -> Mailchimp.SmsCampaign {
        try await self.contract.smsCampaigns.get(smsCampaignId: self.smsCampaignId, MailchimpContracts4.SmsCampaigns.Request.GetQuery(fields: fields, excludeFields: excludeFields))
    }

    public func update(name: String? = nil, folderId: String? = nil, segments: [Int64]? = nil, excludedSegments: [Int64]? = nil) async throws(Mailchimp.Failure) -> Mailchimp.SmsCampaign {
        try await self.contract.smsCampaigns.update(
            smsCampaignId: self.smsCampaignId,
            MailchimpContracts4.SmsCampaigns.Request.Update(name: name, folderId: folderId, segments: segments, excludedSegments: excludedSegments)
        )
    }

    public func delete() async throws(Mailchimp.Failure) { try await self.contract.smsCampaigns.delete(smsCampaignId: self.smsCampaignId) }
}
