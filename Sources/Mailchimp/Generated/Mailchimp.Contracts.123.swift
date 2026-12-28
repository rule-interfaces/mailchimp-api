public import Mailchimp_Publications

extension Mailchimp.Path.ConnectedSite {
    public struct Actions: Sendable {
        package let contract: MailchimpContracts.API
        package let connectedSiteId: String
    }
}

extension Mailchimp.Path.ConnectedSite {
    public var actions: Mailchimp.Path.ConnectedSite.Actions { .init(contract: contract, connectedSiteId: connectedSiteId) }
}
