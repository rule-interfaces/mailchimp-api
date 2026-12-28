public import Form
public import Mailchimp_Contracts_2
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.FileManager {
    public struct Folders: Sendable {
        package let contract: MailchimpContracts.API
    }
}

extension Mailchimp.Path.FileManager {
    public var folders: Mailchimp.Path.FileManager.Folders { .init(contract: contract) }
}

extension Mailchimp.Path.FileManager.Folders {
    public func list(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        count: Int64? = nil,
        offset: Int64? = nil,
        createdBy: String? = nil,
        beforeCreatedAt: String? = nil,
        sinceCreatedAt: String? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts2.FileManager.Folders.Reply.List {
        try await self.contract.fileManager.folders.list(
            MailchimpContracts2.FileManager.Folders.Request.ListQuery(
                fields: fields,
                excludeFields: excludeFields,
                count: count,
                offset: offset,
                createdBy: createdBy,
                beforeCreatedAt: beforeCreatedAt,
                sinceCreatedAt: sinceCreatedAt
            )
        )
    }

    public func create(name: String) async throws(Mailchimp.Failure) -> MailchimpContracts2.FileManager.Folders.Reply.Create {
        try await self.contract.fileManager.folders.create(MailchimpContracts2.FileManager.Folders.Request.Create(name: name))
    }
}
