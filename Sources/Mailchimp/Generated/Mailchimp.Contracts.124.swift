import Mailchimp_Contracts_1
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.ConnectedSite.Actions {
    public struct VerifyScriptInstallation: Sendable {
        package let contract: MailchimpContracts.API
        package let connectedSiteId: String
    }
}

extension Mailchimp.Path.ConnectedSite.Actions {
    public var verifyScriptInstallation: Mailchimp.Path.ConnectedSite.Actions.VerifyScriptInstallation { .init(contract: contract, connectedSiteId: connectedSiteId) }
}

extension Mailchimp.Path.ConnectedSite.Actions.VerifyScriptInstallation {
    public func create() async throws(Mailchimp.Failure) { try await self.contract.connectedSites.actions.verifyScriptInstallation.create(connectedSiteId: self.connectedSiteId) }
}
