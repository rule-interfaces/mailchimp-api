public import Form
public import Mailchimp_Contracts_2
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_2

extension Mailchimp.Path {
    public struct LandingPage: Sendable {
        package let contract: MailchimpContracts.API
        package let pageId: String
    }
}

extension Mailchimp.Path {
    public func landingPage(_ pageId: String) -> Mailchimp.Path.LandingPage { .init(contract: contract, pageId: pageId) }
}

extension Mailchimp.Path.LandingPage {
    public func get(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) async throws(Mailchimp.Failure) -> Mailchimp.LandingPage {
        try await self.contract.landingPages.get(pageId: self.pageId, MailchimpContracts2.LandingPages.Request.GetQuery(fields: fields, excludeFields: excludeFields))
    }

    public func update(
        description: String? = nil,
        listId: String? = nil,
        name: String? = nil,
        storeId: String? = nil,
        title: String? = nil,
        tracking: MailchimpContracts2.LandingPages.Request.Update.Tracking? = nil
    ) async throws(Mailchimp.Failure) -> Mailchimp.LandingPage {
        try await self.contract.landingPages.update(
            pageId: self.pageId,
            MailchimpContracts2.LandingPages.Request.Update(description: description, listId: listId, name: name, storeId: storeId, title: title, tracking: tracking)
        )
    }

    public func delete() async throws(Mailchimp.Failure) { try await self.contract.landingPages.delete(pageId: self.pageId) }
}
