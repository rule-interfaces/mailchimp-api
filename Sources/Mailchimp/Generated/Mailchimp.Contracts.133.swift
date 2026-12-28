import Mailchimp_Contracts_2
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.LandingPage.Actions {
    public struct Publish: Sendable {
        package let contract: MailchimpContracts.API
        package let pageId: String
    }
}

extension Mailchimp.Path.LandingPage.Actions {
    public var publish: Mailchimp.Path.LandingPage.Actions.Publish { .init(contract: contract, pageId: pageId) }
}

extension Mailchimp.Path.LandingPage.Actions.Publish {
    public func create() async throws(Mailchimp.Failure) { try await self.contract.landingPages.actions.publish.create(pageId: self.pageId) }
}
