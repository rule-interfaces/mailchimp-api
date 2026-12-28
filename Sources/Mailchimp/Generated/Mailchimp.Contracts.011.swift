public import Form
public import Mailchimp_Contracts_1
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_1

extension Mailchimp.Path {
    public struct Batches: Sendable {
        package let contract: MailchimpContracts.API
    }
}

extension Mailchimp.Path {
    public var batches: Mailchimp.Path.Batches { .init(contract: contract) }
}

extension Mailchimp.Path.Batches {
    public func list(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        count: Int64? = nil,
        offset: Int64? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts1.Batches.Reply.List {
        try await self.contract.batches.list(MailchimpContracts1.Batches.Request.ListQuery(fields: fields, excludeFields: excludeFields, count: count, offset: offset))
    }

    public func create(operations: [MailchimpContracts1.Batches.Request.Create.Operations]) async throws(Mailchimp.Failure) -> Mailchimp.Batch {
        try await self.contract.batches.create(MailchimpContracts1.Batches.Request.Create(operations: operations))
    }
}
