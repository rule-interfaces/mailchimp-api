public import Mailchimp_Contracts_3
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.List {
    public struct Webhooks: Sendable {
        package let contract: MailchimpContracts.API
        package let listId: String
    }
}

extension Mailchimp.Path.List {
    public var webhooks: Mailchimp.Path.List.Webhooks { .init(contract: contract, listId: listId) }
}

extension Mailchimp.Path.List.Webhooks {
    public func list() async throws(Mailchimp.Failure) -> MailchimpContracts3.Lists.Webhooks.Reply.List { try await self.contract.lists.webhooks.list(listId: self.listId) }

    public func create(
        events: MailchimpContracts3.Lists.Webhooks.Request.Create.Events? = nil,
        sources: MailchimpContracts3.Lists.Webhooks.Request.Create.Sources? = nil,
        url: String? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts3.Lists.Webhooks.Reply.Create {
        try await self.contract.lists.webhooks.create(listId: self.listId, MailchimpContracts3.Lists.Webhooks.Request.Create(events: events, sources: sources, url: url))
    }
}
