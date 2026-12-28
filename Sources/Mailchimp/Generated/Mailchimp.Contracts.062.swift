public import Form
public import Mailchimp_Contracts_3
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.Reporting.FacebookAd {
    public struct EcommerceProductActivity: Sendable {
        package let contract: MailchimpContracts.API
        package let outreachId: String
    }
}

extension Mailchimp.Path.Reporting.FacebookAd {
    public var ecommerceProductActivity: Mailchimp.Path.Reporting.FacebookAd.EcommerceProductActivity { .init(contract: contract, outreachId: outreachId) }
}

extension Mailchimp.Path.Reporting.FacebookAd.EcommerceProductActivity {
    public func list(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        count: Int64? = nil,
        offset: Int64? = nil,
        sortField: MailchimpContracts3.Reporting.FacebookAds.EcommerceProductActivity.Request.ListQuery.SortField? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts3.Reporting.FacebookAds.EcommerceProductActivity.Reply.List {
        try await self.contract.reporting.facebookAds.ecommerceProductActivity.list(
            outreachId: self.outreachId,
            MailchimpContracts3.Reporting.FacebookAds.EcommerceProductActivity.Request.ListQuery(fields: fields, excludeFields: excludeFields, count: count, offset: offset, sortField: sortField)
        )
    }
}
