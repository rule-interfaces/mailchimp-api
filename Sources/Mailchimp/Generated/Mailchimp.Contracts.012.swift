public import Form
import Mailchimp_Contracts_1
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_1

extension Mailchimp.Path {
    public struct CampaignFolders: Sendable {
        package let contract: MailchimpContracts.API
    }
}

extension Mailchimp.Path {
    public var campaignFolders: Mailchimp.Path.CampaignFolders { .init(contract: contract) }
}

extension Mailchimp.Path.CampaignFolders {
    public func get(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        count: Int64? = nil,
        offset: Int64? = nil
    ) async throws(Mailchimp.Failure) -> Mailchimp.CampaignFolders {
        try await self.contract.campaignFolders.get(MailchimpContracts1.CampaignFolders.Request.GetQuery(fields: fields, excludeFields: excludeFields, count: count, offset: offset))
    }

    public func create(name: String) async throws(Mailchimp.Failure) -> Mailchimp.CampaignFolders {
        try await self.contract.campaignFolders.create(MailchimpContracts1.CampaignFolders.Request.Create(name: name))
    }
}
