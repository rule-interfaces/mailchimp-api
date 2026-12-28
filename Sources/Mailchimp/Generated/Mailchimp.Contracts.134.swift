import Mailchimp_Contracts_2
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.LandingPage.Actions {
    public struct Unpublish: Sendable {
        package let contract: MailchimpContracts.API
        package let pageId: String
    }
}

extension Mailchimp.Path.LandingPage.Actions {
    public var unpublish: Mailchimp.Path.LandingPage.Actions.Unpublish { .init(contract: contract, pageId: pageId) }
}

extension Mailchimp.Path.LandingPage.Actions.Unpublish {
    public func create() async throws(Mailchimp.Failure) { try await self.contract.landingPages.actions.unpublish.create(pageId: self.pageId) }
}
