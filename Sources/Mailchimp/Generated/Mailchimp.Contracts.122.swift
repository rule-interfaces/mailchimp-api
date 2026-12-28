public import Form
import Mailchimp_Contracts_1
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_1

extension Mailchimp.Path {
    public struct ConnectedSite: Sendable {
        package let contract: MailchimpContracts.API
        package let connectedSiteId: String
    }
}

extension Mailchimp.Path {
    public func connectedSite(_ connectedSiteId: String) -> Mailchimp.Path.ConnectedSite { .init(contract: contract, connectedSiteId: connectedSiteId) }
}

extension Mailchimp.Path.ConnectedSite {
    public func get(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) async throws(Mailchimp.Failure) -> Mailchimp.ConnectedSite {
        try await self.contract.connectedSites.get(connectedSiteId: self.connectedSiteId, MailchimpContracts1.ConnectedSites.Request.GetQuery(fields: fields, excludeFields: excludeFields))
    }

    public func update(listId: String) async throws(Mailchimp.Failure) -> Mailchimp.ConnectedSite {
        try await self.contract.connectedSites.update(connectedSiteId: self.connectedSiteId, MailchimpContracts1.ConnectedSites.Request.Update(listId: listId))
    }

    public func delete() async throws(Mailchimp.Failure) { try await self.contract.connectedSites.delete(connectedSiteId: self.connectedSiteId) }
}
