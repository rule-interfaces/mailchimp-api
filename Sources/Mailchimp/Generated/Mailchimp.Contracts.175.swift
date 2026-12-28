public import Mailchimp_Contracts_3
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_2

extension Mailchimp.Path.List {
    public struct Webhook: Sendable {
        package let contract: MailchimpContracts.API
        package let listId: String
        package let webhookId: String
    }
}

extension Mailchimp.Path.List {
    public func webhook(_ webhookId: String) -> Mailchimp.Path.List.Webhook { .init(contract: contract, listId: listId, webhookId: webhookId) }
}

extension Mailchimp.Path.List.Webhook {
    public func get() async throws(Mailchimp.Failure) -> Mailchimp.ListWebhooks { try await self.contract.lists.webhooks.get(listId: self.listId, webhookId: self.webhookId) }

    public func update(
        events: MailchimpContracts3.Lists.Webhooks.Request.Update.Events? = nil,
        sources: MailchimpContracts3.Lists.Webhooks.Request.Update.Sources? = nil,
        url: String? = nil
    ) async throws(Mailchimp.Failure) -> Mailchimp.ListWebhooks {
        try await self.contract.lists.webhooks.update(listId: self.listId, webhookId: self.webhookId, MailchimpContracts3.Lists.Webhooks.Request.Update(events: events, sources: sources, url: url))
    }

    public func delete() async throws(Mailchimp.Failure) { try await self.contract.lists.webhooks.delete(listId: self.listId, webhookId: self.webhookId) }
}
