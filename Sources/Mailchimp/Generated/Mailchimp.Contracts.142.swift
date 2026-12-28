public import Form
public import Mailchimp_Contracts_3
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.List {
    public struct Locations: Sendable {
        package let contract: MailchimpContracts.API
        package let listId: String
    }
}

extension Mailchimp.Path.List {
    public var locations: Mailchimp.Path.List.Locations { .init(contract: contract, listId: listId) }
}

extension Mailchimp.Path.List.Locations {
    public func list(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) async throws(Mailchimp.Failure) -> MailchimpContracts3.Lists.Locations.Reply.List {
        try await self.contract.lists.locations.list(listId: self.listId, MailchimpContracts3.Lists.Locations.Request.ListQuery(fields: fields, excludeFields: excludeFields))
    }
}
