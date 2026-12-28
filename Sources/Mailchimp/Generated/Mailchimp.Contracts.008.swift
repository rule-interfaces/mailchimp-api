public import Form
public import Mailchimp_Contracts_1
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path {
    public struct AuthorizedApps: Sendable {
        package let contract: MailchimpContracts.API
    }
}

extension Mailchimp.Path {
    public var authorizedApps: Mailchimp.Path.AuthorizedApps { .init(contract: contract) }
}

extension Mailchimp.Path.AuthorizedApps {
    public func list(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        count: Int64? = nil,
        offset: Int64? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts1.AuthorizedApps.Reply.List {
        try await self.contract.authorizedApps.list(MailchimpContracts1.AuthorizedApps.Request.ListQuery(fields: fields, excludeFields: excludeFields, count: count, offset: offset))
    }
}
