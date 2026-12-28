import Mailchimp_Contracts_1
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.ConnectedSite.Actions {
    public struct EnablePixel: Sendable {
        package let contract: MailchimpContracts.API
        package let connectedSiteId: String
    }
}

extension Mailchimp.Path.ConnectedSite.Actions {
    public var enablePixel: Mailchimp.Path.ConnectedSite.Actions.EnablePixel { .init(contract: contract, connectedSiteId: connectedSiteId) }
}

extension Mailchimp.Path.ConnectedSite.Actions.EnablePixel {
    public func create() async throws(Mailchimp.Failure) { try await self.contract.connectedSites.actions.enablePixel.create(connectedSiteId: self.connectedSiteId) }
}
