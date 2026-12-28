public import Form
public import Mailchimp_Contracts_2
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_2

extension Mailchimp.Path.FileManager {
    public struct Files: Sendable {
        package let contract: MailchimpContracts.API
    }
}

extension Mailchimp.Path.FileManager {
    public var files: Mailchimp.Path.FileManager.Files { .init(contract: contract) }
}

extension Mailchimp.Path.FileManager.Files {
    public func list(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        count: Int64? = nil,
        offset: Int64? = nil,
        type: String? = nil,
        createdBy: String? = nil,
        beforeCreatedAt: String? = nil,
        sinceCreatedAt: String? = nil,
        sortField: MailchimpContracts2.FileManager.Files.Request.ListQuery.SortField? = nil,
        sortDir: MailchimpContracts2.FileManager.Files.Request.ListQuery.SortDir? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts2.FileManager.Files.Reply.List {
        try await self.contract.fileManager.files.list(
            MailchimpContracts2.FileManager.Files.Request.ListQuery(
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

    public func create(fileData: String, name: String, folderId: Int64? = nil) async throws(Mailchimp.Failure) -> Mailchimp.GalleryFile {
        try await self.contract.fileManager.files.create(MailchimpContracts2.FileManager.Files.Request.Create(fileData: fileData, name: name, folderId: folderId))
    }
}
