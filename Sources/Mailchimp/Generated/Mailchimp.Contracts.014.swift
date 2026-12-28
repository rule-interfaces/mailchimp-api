public import Form
public import Mailchimp_Contracts_1
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_1

extension Mailchimp.Path {
    public struct ConnectedSites: Sendable {
        package let contract: MailchimpContracts.API
    }
}

extension Mailchimp.Path {
    public var connectedSites: Mailchimp.Path.ConnectedSites { .init(contract: contract) }
}

extension Mailchimp.Path.ConnectedSites {
    public func list(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        count: Int64? = nil,
        offset: Int64? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts1.ConnectedSites.Reply.List {
        try await self.contract.connectedSites.list(MailchimpContracts1.ConnectedSites.Request.ListQuery(fields: fields, excludeFields: excludeFields, count: count, offset: offset))
    }

    public func create(domain: String, foreignId: String, listId: String? = nil) async throws(Mailchimp.Failure) -> Mailchimp.ConnectedSite {
        try await self.contract.connectedSites.create(MailchimpContracts1.ConnectedSites.Request.Create(domain: domain, foreignId: foreignId, listId: listId))
    }
}
