public import Form
import Mailchimp_Contracts_2
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_2

extension Mailchimp.Path {
    public struct FacebookAd: Sendable {
        package let contract: MailchimpContracts.API
        package let outreachId: String
    }
}

extension Mailchimp.Path {
    public func facebookAd(_ outreachId: String) -> Mailchimp.Path.FacebookAd { .init(contract: contract, outreachId: outreachId) }
}

extension Mailchimp.Path.FacebookAd {
    public func get(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) async throws(Mailchimp.Failure) -> Mailchimp.FacebookAds {
        try await self.contract.facebookAds.get(outreachId: self.outreachId, MailchimpContracts2.FacebookAds.Request.GetQuery(fields: fields, excludeFields: excludeFields))
    }
}
