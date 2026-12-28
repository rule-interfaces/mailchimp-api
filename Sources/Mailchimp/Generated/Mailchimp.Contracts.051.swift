public import Form
import Mailchimp_Contracts_2
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_2

extension Mailchimp.Path.FileManager {
    public struct File: Sendable {
        package let contract: MailchimpContracts.API
        package let fileId: String
    }
}

extension Mailchimp.Path.FileManager {
    public func file(_ fileId: String) -> Mailchimp.Path.FileManager.File { .init(contract: contract, fileId: fileId) }
}

extension Mailchimp.Path.FileManager.File {
    public func get(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) async throws(Mailchimp.Failure) -> Mailchimp.GalleryFile {
        try await self.contract.fileManager.files.get(fileId: self.fileId, MailchimpContracts2.FileManager.Files.Request.GetQuery(fields: fields, excludeFields: excludeFields))
    }

    public func update(folderId: Int64? = nil, name: String? = nil) async throws(Mailchimp.Failure) -> Mailchimp.GalleryFile {
        try await self.contract.fileManager.files.update(fileId: self.fileId, MailchimpContracts2.FileManager.Files.Request.Update(folderId: folderId, name: name))
    }

    public func delete() async throws(Mailchimp.Failure) { try await self.contract.fileManager.files.delete(fileId: self.fileId) }
}
