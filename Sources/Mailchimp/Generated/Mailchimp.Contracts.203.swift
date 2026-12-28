public import Form
public import Mailchimp_Contracts_4
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path {
    public struct TemplateFolder: Sendable {
        package let contract: MailchimpContracts.API
        package let folderId: String
    }
}

extension Mailchimp.Path {
    public func templateFolder(_ folderId: String) -> Mailchimp.Path.TemplateFolder { .init(contract: contract, folderId: folderId) }
}

extension Mailchimp.Path.TemplateFolder {
    public func get(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) async throws(Mailchimp.Failure) -> MailchimpContracts4.TemplateFolders.Reply.Get {
        try await self.contract.templateFolders.get(folderId: self.folderId, MailchimpContracts4.TemplateFolders.Request.GetQuery(fields: fields, excludeFields: excludeFields))
    }

    public func update(name: String) async throws(Mailchimp.Failure) -> MailchimpContracts4.TemplateFolders.Reply.Update {
        try await self.contract.templateFolders.update(folderId: self.folderId, MailchimpContracts4.TemplateFolders.Request.Update(name: name))
    }

    public func delete() async throws(Mailchimp.Failure) { try await self.contract.templateFolders.delete(folderId: self.folderId) }
}
