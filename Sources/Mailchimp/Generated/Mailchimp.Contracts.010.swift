public import Form
public import Mailchimp_Contracts_1
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path {
    public struct BatchWebhooks: Sendable {
        package let contract: MailchimpContracts.API
    }
}

extension Mailchimp.Path {
    public var batchWebhooks: Mailchimp.Path.BatchWebhooks { .init(contract: contract) }
}

extension Mailchimp.Path.BatchWebhooks {
    public func list(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        count: Int64? = nil,
        offset: Int64? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts1.BatchWebhooks.Reply.List {
        try await self.contract.batchWebhooks.list(MailchimpContracts1.BatchWebhooks.Request.ListQuery(fields: fields, excludeFields: excludeFields, count: count, offset: offset))
    }

    public func create(url: String, enabled: Bool? = nil) async throws(Mailchimp.Failure) -> MailchimpContracts1.BatchWebhooks.Reply.Create {
        try await self.contract.batchWebhooks.create(MailchimpContracts1.BatchWebhooks.Request.Create(url: url, enabled: enabled))
    }
}
