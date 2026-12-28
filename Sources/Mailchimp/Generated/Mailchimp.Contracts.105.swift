public import Form
import Mailchimp_Contracts_1
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_1

extension Mailchimp.Path {
    public struct Batch: Sendable {
        package let contract: MailchimpContracts.API
        package let batchId: String
    }
}

extension Mailchimp.Path {
    public func batch(_ batchId: String) -> Mailchimp.Path.Batch { .init(contract: contract, batchId: batchId) }
}

extension Mailchimp.Path.Batch {
    public func get(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) async throws(Mailchimp.Failure) -> Mailchimp.Batch {
        try await self.contract.batches.get(batchId: self.batchId, MailchimpContracts1.Batches.Request.GetQuery(fields: fields, excludeFields: excludeFields))
    }

    public func delete() async throws(Mailchimp.Failure) { try await self.contract.batches.delete(batchId: self.batchId) }
}
