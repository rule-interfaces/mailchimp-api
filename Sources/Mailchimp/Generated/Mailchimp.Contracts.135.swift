public import Form
public import Mailchimp_Contracts_2
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.LandingPage {
    public struct Content: Sendable {
        package let contract: MailchimpContracts.API
        package let pageId: String
    }
}

extension Mailchimp.Path.LandingPage {
    public var content: Mailchimp.Path.LandingPage.Content { .init(contract: contract, pageId: pageId) }
}

extension Mailchimp.Path.LandingPage.Content {
    public func get(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) async throws(Mailchimp.Failure) -> MailchimpContracts2.LandingPages.Content.Reply.Get {
        try await self.contract.landingPages.content.get(pageId: self.pageId, MailchimpContracts2.LandingPages.Content.Request.GetQuery(fields: fields, excludeFields: excludeFields))
    }
}
