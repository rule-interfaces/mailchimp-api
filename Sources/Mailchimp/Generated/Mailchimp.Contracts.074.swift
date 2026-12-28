public import Form
public import Mailchimp_Contracts_4
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path {
    public struct TemplateFolders: Sendable {
        package let contract: MailchimpContracts.API
    }
}

extension Mailchimp.Path {
    public var templateFolders: Mailchimp.Path.TemplateFolders { .init(contract: contract) }
}

extension Mailchimp.Path.TemplateFolders {
    public func list(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        count: Int64? = nil,
        offset: Int64? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts4.TemplateFolders.Reply.List {
        try await self.contract.templateFolders.list(MailchimpContracts4.TemplateFolders.Request.ListQuery(fields: fields, excludeFields: excludeFields, count: count, offset: offset))
    }

    public func create(name: String) async throws(Mailchimp.Failure) -> MailchimpContracts4.TemplateFolders.Reply.Create {
        try await self.contract.templateFolders.create(MailchimpContracts4.TemplateFolders.Request.Create(name: name))
    }
}
