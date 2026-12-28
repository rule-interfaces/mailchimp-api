public import Form
public import Mailchimp_Contracts_2
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.FileManager.Folder {
    public struct Files: Sendable {
        package let contract: MailchimpContracts.API
        package let folderId: String
    }
}

extension Mailchimp.Path.FileManager.Folder {
    public var files: Mailchimp.Path.FileManager.Folder.Files { .init(contract: contract, folderId: folderId) }
}

extension Mailchimp.Path.FileManager.Folder.Files {
    public func list(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        count: Int64? = nil,
        offset: Int64? = nil,
        type: String? = nil,
        createdBy: String? = nil,
        beforeCreatedAt: String? = nil,
        sinceCreatedAt: String? = nil,
        sortField: MailchimpContracts2.FileManager.Folders.Files.Request.ListQuery.SortField? = nil,
        sortDir: MailchimpContracts2.FileManager.Folders.Files.Request.ListQuery.SortDir? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts2.FileManager.Folders.Files.Reply.List {
        try await self.contract.fileManager.folders.files.list(
            folderId: self.folderId,
            MailchimpContracts2.FileManager.Folders.Files.Request.ListQuery(
                fields: fields,
                excludeFields: excludeFields,
                count: count,
                offset: offset,
                type: type,
                createdBy: createdBy,
                beforeCreatedAt: beforeCreatedAt,
                sinceCreatedAt: sinceCreatedAt,
                sortField: sortField,
                sortDir: sortDir
            )
        )
    }
}
