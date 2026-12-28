public import Form
public import Mailchimp_Contracts_2
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path {
    public struct FacebookAds: Sendable {
        package let contract: MailchimpContracts.API
    }
}

extension Mailchimp.Path {
    public var facebookAds: Mailchimp.Path.FacebookAds { .init(contract: contract) }
}

extension Mailchimp.Path.FacebookAds {
    public func list(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        count: Int64? = nil,
        offset: Int64? = nil,
        sortField: MailchimpContracts2.FacebookAds.Request.ListQuery.SortField? = nil,
        sortDir: MailchimpContracts2.FacebookAds.Request.ListQuery.SortDir? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts2.FacebookAds.Reply.List {
        try await self.contract.facebookAds.list(
            MailchimpContracts2.FacebookAds.Request.ListQuery(fields: fields, excludeFields: excludeFields, count: count, offset: offset, sortField: sortField, sortDir: sortDir)
        )
    }
}
