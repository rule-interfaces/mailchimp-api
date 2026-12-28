public import Form
public import Mailchimp_Contracts_2
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.FileManager {
    public struct Folder: Sendable {
        package let contract: MailchimpContracts.API
        package let folderId: String
    }
}

extension Mailchimp.Path.FileManager {
    public func folder(_ folderId: String) -> Mailchimp.Path.FileManager.Folder { .init(contract: contract, folderId: folderId) }
}

extension Mailchimp.Path.FileManager.Folder {
    public func get(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) async throws(Mailchimp.Failure) -> MailchimpContracts2.FileManager.Folders.Reply.Get {
        try await self.contract.fileManager.folders.get(folderId: self.folderId, MailchimpContracts2.FileManager.Folders.Request.GetQuery(fields: fields, excludeFields: excludeFields))
    }

    public func update(name: String) async throws(Mailchimp.Failure) -> MailchimpContracts2.FileManager.Folders.Reply.Update {
        try await self.contract.fileManager.folders.update(folderId: self.folderId, MailchimpContracts2.FileManager.Folders.Request.Update(name: name))
    }

    public func delete() async throws(Mailchimp.Failure) { try await self.contract.fileManager.folders.delete(folderId: self.folderId) }
}
