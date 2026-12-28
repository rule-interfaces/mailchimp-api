public import Form
import Mailchimp_Contracts_1
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_1

extension Mailchimp.Path {
    public struct BatchWebhook: Sendable {
        package let contract: MailchimpContracts.API
        package let batchWebhookId: String
    }
}

extension Mailchimp.Path {
    public func batchWebhook(_ batchWebhookId: String) -> Mailchimp.Path.BatchWebhook { .init(contract: contract, batchWebhookId: batchWebhookId) }
}

extension Mailchimp.Path.BatchWebhook {
    public func get(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) async throws(Mailchimp.Failure) -> Mailchimp.BatchWebhook {
        try await self.contract.batchWebhooks.get(batchWebhookId: self.batchWebhookId, MailchimpContracts1.BatchWebhooks.Request.GetQuery(fields: fields, excludeFields: excludeFields))
    }

    public func update(enabled: Bool? = nil, url: String? = nil) async throws(Mailchimp.Failure) -> Mailchimp.BatchWebhook {
        try await self.contract.batchWebhooks.update(batchWebhookId: self.batchWebhookId, MailchimpContracts1.BatchWebhooks.Request.Update(enabled: enabled, url: url))
    }

    public func delete() async throws(Mailchimp.Failure) { try await self.contract.batchWebhooks.delete(batchWebhookId: self.batchWebhookId) }
}
