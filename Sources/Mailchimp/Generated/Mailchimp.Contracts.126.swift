import Mailchimp_Contracts_1
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.ConnectedSite.Actions {
    public struct DisablePixel: Sendable {
        package let contract: MailchimpContracts.API
        package let connectedSiteId: String
    }
}

extension Mailchimp.Path.ConnectedSite.Actions {
    public var disablePixel: Mailchimp.Path.ConnectedSite.Actions.DisablePixel { .init(contract: contract, connectedSiteId: connectedSiteId) }
}

extension Mailchimp.Path.ConnectedSite.Actions.DisablePixel {
    public func create() async throws(Mailchimp.Failure) { try await self.contract.connectedSites.actions.disablePixel.create(connectedSiteId: self.connectedSiteId) }
}
