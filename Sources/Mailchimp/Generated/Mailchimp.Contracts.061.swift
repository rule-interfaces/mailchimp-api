public import Form
import Mailchimp_Contracts_3
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_2

extension Mailchimp.Path.Reporting {
    public struct FacebookAd: Sendable {
        package let contract: MailchimpContracts.API
        package let outreachId: String
    }
}

extension Mailchimp.Path.Reporting {
    public func facebookAd(_ outreachId: String) -> Mailchimp.Path.Reporting.FacebookAd { .init(contract: contract, outreachId: outreachId) }
}

extension Mailchimp.Path.Reporting.FacebookAd {
    public func get(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) async throws(Mailchimp.Failure) -> Mailchimp.ReportingFacebookAd {
        try await self.contract.reporting.facebookAds.get(outreachId: self.outreachId, MailchimpContracts3.Reporting.FacebookAds.Request.GetQuery(fields: fields, excludeFields: excludeFields))
    }
}
