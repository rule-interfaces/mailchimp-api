public import Form
public import Mailchimp_Contracts_3
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.Reporting {
    public struct FacebookAds: Sendable {
        package let contract: MailchimpContracts.API
    }
}

extension Mailchimp.Path.Reporting {
    public var facebookAds: Mailchimp.Path.Reporting.FacebookAds { .init(contract: contract) }
}

extension Mailchimp.Path.Reporting.FacebookAds {
    public func list(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        count: Int64? = nil,
        offset: Int64? = nil,
        sortField: MailchimpContracts3.Reporting.FacebookAds.Request.ListQuery.SortField? = nil,
        sortDir: MailchimpContracts3.Reporting.FacebookAds.Request.ListQuery.SortDir? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts3.Reporting.FacebookAds.Reply.List {
        try await self.contract.reporting.facebookAds.list(
            MailchimpContracts3.Reporting.FacebookAds.Request.ListQuery(fields: fields, excludeFields: excludeFields, count: count, offset: offset, sortField: sortField, sortDir: sortDir)
        )
    }
}
