public import Form
public import Mailchimp_Contracts_4
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.Template {
    public struct DefaultContent: Sendable {
        package let contract: MailchimpContracts.API
        package let templateId: String
    }
}

extension Mailchimp.Path.Template {
    public var defaultContent: Mailchimp.Path.Template.DefaultContent { .init(contract: contract, templateId: templateId) }
}

extension Mailchimp.Path.Template.DefaultContent {
    public func get(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) async throws(Mailchimp.Failure) -> MailchimpContracts4.Templates.DefaultContent.Reply.Get {
        try await self.contract.templates.defaultContent.get(templateId: self.templateId, MailchimpContracts4.Templates.DefaultContent.Request.GetQuery(fields: fields, excludeFields: excludeFields))
    }
}
