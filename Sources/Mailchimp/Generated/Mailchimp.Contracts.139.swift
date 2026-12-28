public import Form
public import Mailchimp_Contracts_3
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.List {
    public struct Clients: Sendable {
        package let contract: MailchimpContracts.API
        package let listId: String
    }
}

extension Mailchimp.Path.List {
    public var clients: Mailchimp.Path.List.Clients { .init(contract: contract, listId: listId) }
}

extension Mailchimp.Path.List.Clients {
    public func list(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) async throws(Mailchimp.Failure) -> MailchimpContracts3.Lists.Clients.Reply.List {
        try await self.contract.lists.clients.list(listId: self.listId, MailchimpContracts3.Lists.Clients.Request.ListQuery(fields: fields, excludeFields: excludeFields))
    }
}
