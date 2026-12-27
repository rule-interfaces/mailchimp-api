public import Mailchimp_Types

extension Mailchimp.Path.LandingPage {
    public struct Actions: Sendable {
        package let contract: MailchimpContracts.API
        package let pageId: String
    }
}

extension Mailchimp.Path.LandingPage {
    public var actions: Mailchimp.Path.LandingPage.Actions { .init(contract: contract, pageId: pageId) }
}
