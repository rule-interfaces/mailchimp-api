public import Form
import Mailchimp_Contracts_3
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_2

extension Mailchimp.Path.Reporting {
    public struct LandingPage: Sendable {
        package let contract: MailchimpContracts.API
        package let outreachId: String
    }
}

extension Mailchimp.Path.Reporting {
    public func landingPage(_ outreachId: String) -> Mailchimp.Path.Reporting.LandingPage { .init(contract: contract, outreachId: outreachId) }
}

extension Mailchimp.Path.Reporting.LandingPage {
    public func get(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) async throws(Mailchimp.Failure) -> Mailchimp.LandingPageReport {
        try await self.contract.reporting.landingPages.get(outreachId: self.outreachId, MailchimpContracts3.Reporting.LandingPages.Request.GetQuery(fields: fields, excludeFields: excludeFields))
    }
}
