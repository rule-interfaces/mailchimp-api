public import Form
public import Mailchimp_Contracts_1
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path {
    public struct CampaignFolder: Sendable {
        package let contract: MailchimpContracts.API
        package let folderId: String
    }
}

extension Mailchimp.Path {
    public func campaignFolder(_ folderId: String) -> Mailchimp.Path.CampaignFolder { .init(contract: contract, folderId: folderId) }
}

extension Mailchimp.Path.CampaignFolder {
    public func get(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) async throws(Mailchimp.Failure) -> MailchimpContracts1.CampaignFolders.Reply.GetFolderId {
        try await self.contract.campaignFolders.get(folderId: self.folderId, MailchimpContracts1.CampaignFolders.Request.GetFolderIdQuery(fields: fields, excludeFields: excludeFields))
    }

    public func update(name: String) async throws(Mailchimp.Failure) -> MailchimpContracts1.CampaignFolders.Reply.Update {
        try await self.contract.campaignFolders.update(folderId: self.folderId, MailchimpContracts1.CampaignFolders.Request.Update(name: name))
    }

    public func delete() async throws(Mailchimp.Failure) { try await self.contract.campaignFolders.delete(folderId: self.folderId) }
}
