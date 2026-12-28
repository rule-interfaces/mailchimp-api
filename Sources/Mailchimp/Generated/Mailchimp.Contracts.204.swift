public import Form
import Mailchimp_Contracts_4
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path {
    public struct Template: Sendable {
        package let contract: MailchimpContracts.API
        package let templateId: String
    }
}

extension Mailchimp.Path {
    public func template(_ templateId: String) -> Mailchimp.Path.Template { .init(contract: contract, templateId: templateId) }
}

extension Mailchimp.Path.Template {
    public func get(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) async throws(Mailchimp.Failure) -> Mailchimp.TemplateInstance {
        try await self.contract.templates.get(templateId: self.templateId, MailchimpContracts4.Templates.Request.GetQuery(fields: fields, excludeFields: excludeFields))
    }

    public func update(folderId: String? = nil, html: String? = nil, name: String? = nil) async throws(Mailchimp.Failure) -> Mailchimp.TemplateInstance {
        try await self.contract.templates.update(templateId: self.templateId, MailchimpContracts4.Templates.Request.Update(folderId: folderId, html: html, name: name))
    }

    public func delete() async throws(Mailchimp.Failure) { try await self.contract.templates.delete(templateId: self.templateId) }
}
