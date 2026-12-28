public import Form
public import Mailchimp_Contracts_1
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path {
    public struct AccountExport: Sendable {
        package let contract: MailchimpContracts.API
        package let exportId: String
    }
}

extension Mailchimp.Path {
    public func accountExport(_ exportId: String) -> Mailchimp.Path.AccountExport { .init(contract: contract, exportId: exportId) }
}

extension Mailchimp.Path.AccountExport {
    public func get(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) async throws(Mailchimp.Failure) -> MailchimpContracts1.AccountExports.Reply.Get {
        try await self.contract.accountExports.get(exportId: self.exportId, MailchimpContracts1.AccountExports.Request.GetQuery(fields: fields, excludeFields: excludeFields))
    }
}
