public import Form
public import Mailchimp_Contracts_4
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path {
    public struct Templates: Sendable {
        package let contract: MailchimpContracts.API
    }
}

extension Mailchimp.Path {
    public var templates: Mailchimp.Path.Templates { .init(contract: contract) }
}

extension Mailchimp.Path.Templates {
    public func list(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        count: Int64? = nil,
        offset: Int64? = nil,
        createdBy: String? = nil,
        sinceDateCreated: String? = nil,
        beforeDateCreated: String? = nil,
        type: String? = nil,
        category: String? = nil,
        folderId: String? = nil,
        sortField: MailchimpContracts4.Templates.Request.ListQuery.SortField? = nil,
        contentType: MailchimpContracts4.Templates.Request.ListQuery.ContentType? = nil,
        sortDir: MailchimpContracts4.Templates.Request.ListQuery.SortDir? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts4.Templates.Reply.List {
        try await self.contract.templates.list(
            MailchimpContracts4.Templates.Request.ListQuery(
                fields: fields,
                excludeFields: excludeFields,
                count: count,
                offset: offset,
                createdBy: createdBy,
                sinceDateCreated: sinceDateCreated,
                beforeDateCreated: beforeDateCreated,
                type: type,
                category: category,
                folderId: folderId,
                sortField: sortField,
                contentType: contentType,
                sortDir: sortDir
            )
        )
    }

    public func create(html: String, name: String, folderId: String? = nil) async throws(Mailchimp.Failure) -> Mailchimp.TemplateInstance {
        try await self.contract.templates.create(MailchimpContracts4.Templates.Request.Create(html: html, name: name, folderId: folderId))
    }
}
